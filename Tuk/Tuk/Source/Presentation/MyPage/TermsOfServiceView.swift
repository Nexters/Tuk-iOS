//
//  TermsOfServiceView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct TermsOfServiceView: View {
    // TODO: 로딩 화면 결정 후 사용
    @State private var isLoading = true
    @State private var progress: Double = 0

    private let serviceURL = URL(string: "https://www.tuk.kr/service-policy")!

    var body: some View {
        VStack(spacing: 0) {
            TUKNavigationCancelBar(title: "서비스 이용약관", cancelActionType: .pop)
                .padding(.horizontal, 16)
            TUKWebView(url: serviceURL, isLoading: $isLoading, progress: $progress)
                .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    TermsOfServiceView()
}
