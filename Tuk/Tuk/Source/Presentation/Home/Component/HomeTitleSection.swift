//
//  HomeTitleSection.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import SwiftUI

struct HomeTitleSection: View {
    @EnvironmentObject var router: NavigationRouter
    @Binding var isLoggedIn: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack(alignment: .top) {
                Text(isLoggedIn ? "요즘 나의 친구들은\n어떻게 지내고 있을까요" : "누군가 나의 연락을\n기다리고 있을지도")
                    .font(.notoSerifKR(.medium, size: 26))
                    .multilineTextAlignment(.leading)
                Spacer()
            }
            
            if (isLoggedIn) {
                Button(action: {
                    router.push(.receivedInvitaionView)
                }) {
                    HStack(spacing: 2) {
                        Text("받은 초대장")
                            .foregroundColor(.gray)
                            .font(.pretendard(.regular, size: 14))
                        Image("ic_arrow_right_gray")
                            .frame(width: 18, height: 18)
                    }
                }
            }
        }
    }
}
