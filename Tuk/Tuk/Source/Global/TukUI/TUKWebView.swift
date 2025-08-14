//
//  TUKWebView.swift
//  Tuk
//
//  Created by 김수민 on 8/14/25.
//

import SwiftUI
import WebKit

enum TokenInjectionStrategy {
    case none
    case sessionStorage
}

struct TUKWebView: UIViewRepresentable {
    let url: URL
    @Binding var isLoading: Bool
    @Binding var progress: Double

    var onMessage: ((String, Any?) -> Void)? = nil

    var tokenStrategy: TokenInjectionStrategy = .none

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        let ucc = WKUserContentController()

        if case .sessionStorage = tokenStrategy {
            let token = TokenManager().loadAccessToken()
            if token.isEmpty == false {
                let storageKey = "accessToken"
                let jsCode = """
                try { sessionStorage.setItem('\(jsEscape(storageKey))', '\(jsEscape(token))'); } catch(e) {}
                """
                let userScript = WKUserScript(
                    source: jsCode,
                    injectionTime: .atDocumentStart,
                    forMainFrameOnly: false
                )
                ucc.addUserScript(userScript)
            }
        }

        if onMessage != nil {
            ["navigateGatheringDetail", "navigateHome", "requestTokenRefresh"].forEach {
                ucc.add(context.coordinator, name: $0)
            }
        }

        config.userContentController = ucc

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        webView.allowsBackForwardNavigationGestures = true

        // KVO for progress
        webView.addObserver(context.coordinator,
                            forKeyPath: #keyPath(WKWebView.estimatedProgress),
                            options: .new,
                            context: nil)

        // Load
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        if uiView.url != url {
            uiView.load(URLRequest(url: url))
        }
    }

    static func dismantleUIView(_ uiView: WKWebView, coordinator: Coordinator) {
        uiView.removeObserver(coordinator, forKeyPath: #keyPath(WKWebView.estimatedProgress))
        ["navigateGatheringDetail", "navigateHome", "requestTokenRefresh"].forEach {
            uiView.configuration.userContentController.removeScriptMessageHandler(forName: $0)
        }
    }

    final class Coordinator: NSObject, WKNavigationDelegate, WKScriptMessageHandler {
        private let parent: TUKWebView
        init(_ parent: TUKWebView) { self.parent = parent }

        override func observeValue(forKeyPath keyPath: String?, of object: Any?,
                                   change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
            guard keyPath == "estimatedProgress",
                  let webView = object as? WKWebView else { return }

            DispatchQueue.main.async { [weak self] in
                self?.parent.progress = webView.estimatedProgress
            }
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            DispatchQueue.main.async { [weak self] in self?.parent.isLoading = true }
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            DispatchQueue.main.async { [weak self] in
                self?.parent.isLoading = false
                self?.parent.progress = 1.0
            }
        }

        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            if message.name == "requestTokenRefresh" {
                let newToken = TokenManager().loadAccessToken()
                if newToken.isEmpty == false {
                    let js = "try { sessionStorage.setItem('accessToken', '\(jsEscape(newToken))'); } catch(e) {}"
                    (message.webView ?? userContentController.value(forKey: "webView") as? WKWebView)?
                        .evaluateJavaScript(js, completionHandler: nil)
                }
            }
            parent.onMessage?(message.name, message.body)
        }
    }
}

// MARK: - Helpers
private func jsEscape(_ s: String) -> String {
    s
        .replacingOccurrences(of: "\\", with: "\\\\")
        .replacingOccurrences(of: "'",  with: "\\'")
        .replacingOccurrences(of: "\n", with: "\\n")
        .replacingOccurrences(of: "\r", with: "\\r")
}
