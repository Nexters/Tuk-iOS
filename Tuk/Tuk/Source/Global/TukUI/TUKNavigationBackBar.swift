//
//  TUKNavigationBackBar.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import SwiftUI

struct TUKNavigationBackBar: View {
    @EnvironmentObject var router: NavigationRouter
    public let title: String

    init (title: String = "") {
        self.title = title
    }

    var body: some View {
        HStack (spacing: 5) {
            Button(action: {
                router.pop()
            }) {
                Image("ic_arrow_backward")
                    .resizable()
                    .frame(width: 32, height: 32)
            }
            .padding(.vertical, 16)
            .padding(.leading, 20)
            
            Text(title)
                .font(.notoSerifKR(.medium, size: 18))

            Spacer()
        }
    }
}

#Preview {
    TUKNavigationBackBar(title: "받은 초대장")
}
