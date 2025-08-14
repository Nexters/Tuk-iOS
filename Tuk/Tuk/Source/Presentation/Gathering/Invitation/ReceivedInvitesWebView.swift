//
//  ReceivedInvitesWebView.swift
//  Tuk
//
//  Created by 김수민 on 8/14/25.
//

import SwiftUI

struct ReceivedInvitesWebView: View {
    @EnvironmentObject private var router: NavigationRouter
    @State private var isLoading: Bool = true
    @State private var progress: Double = 0

    public let gatheringId: Int

    private var url: URL {
        URL(string: "https://www.tuk.kr/gathering/\(gatheringId)/invites")!
    }

    var body: some View {
        VStack(spacing: 0) {
            TUKWebView(
                url: url,
                isLoading: $isLoading,
                progress: $progress,
                onMessage: { name, body in
                    switch name {
                    case "navigateGatheringDetail":
                        router.pop()

                    case "navigateHome":
                        router.popToRoot()

                    case "requestTokenRefresh":
                        break

                    default: break
                    }
                }, tokenStrategy: .sessionStorage
            )
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    ReceivedInvitesWebView(gatheringId: 0)
}
