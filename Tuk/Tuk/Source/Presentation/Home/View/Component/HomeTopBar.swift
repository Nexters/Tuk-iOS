//
//  HomeTopBar.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import SwiftUI

struct HomeTopBar: View {
    @EnvironmentObject var router: NavigationRouter
    @EnvironmentObject var session: SessionManager

    var body: some View {
        HStack {
            Spacer()
            Button(action: {
                if (session.isLoggedIn) {
                    router.push(.myPage)
                } else {
                    // TODO: [토큰 기능 처리 후]
                    router.push(.login)
                }
            }) {
                Image("ic_person")
                    .resizable()
                    .frame(width: 32, height: 32)
            }.padding(.horizontal, 20)
        }
    }
}

#Preview {
    HomeTopBar()
}
