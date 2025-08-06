//
//  PrivacyPolicyView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct PrivacyPolicyView: View {
    var body: some View {
        VStack() {
            TUKNavigationCancelBar(title: "개인정보 처리방침", cancelActionType: .pop)
            Spacer()
        }
    }
}

#Preview {
    PrivacyPolicyView()
}
