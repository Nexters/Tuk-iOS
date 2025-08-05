//
//  TUKNavigationCancelBar.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import SwiftUI

struct TUKNavigationCancelBar: View {
    @EnvironmentObject var router: NavigationRouter
    let title: String
    
    init(title: String = "") {
        self.title = title
    }

    var body: some View {
        ZStack(alignment: .trailing) {
            HStack (spacing: 5) {
                Spacer()
                Text(title)
                    .font(.pretendard(.regular, size: 14))
                Spacer()
            }

            Button(action: {
                router.pop()
            }) {
                Image("ic_cancel")
                    .resizable()
                    .frame(width: 32, height: 32)
            }
            .padding(.vertical, 16)
            .padding(.trailing, 20)
        }
    }
}

#Preview {
    TUKNavigationCancelBar(title: "서비스 이용약관")
}
