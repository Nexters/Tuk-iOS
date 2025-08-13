//
//  PrivacyPolicyView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct PrivacyPolicyView: View {
    // TODO: 로딩 화면 결정 후 사용
    @State private var isLoading = true
    @State private var progress: Double = 0
    
    private let privacyURL = URL(string: "https://www.tuk.kr/privacy-policy")!
    
    var body: some View {
        VStack() {
            TUKNavigationCancelBar(title: "개인정보 처리방침", cancelActionType: .pop)
                .padding(.horizontal, 16)
            TUKWebView(url: privacyURL, isLoading: $isLoading, progress: $progress)
                .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    PrivacyPolicyView()
}
