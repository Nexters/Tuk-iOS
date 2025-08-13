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
        HStack(alignment: .top) {
            Text(isLoggedIn ? "요즘 나의 친구들은\n어떻게 지내고 있을까요" : "누군가 나의 연락을\n기다리고 있을지도")
                .font(.notoSerifKR(.medium, size: 26))
                .multilineTextAlignment(.leading)
            Spacer()
        }
    }
}
