//
//  TermsOfServiceView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct TermsOfServiceView: View {
    var body: some View {
        VStack() {
            TUKNavigationCancelBar(title: "서비스 이용약관", cancelActionType: .pop)
            Spacer()
        }
    }
}

#Preview {
    TermsOfServiceView()
}
