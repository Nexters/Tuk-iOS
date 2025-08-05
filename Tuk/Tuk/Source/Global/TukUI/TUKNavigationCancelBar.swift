//
//  TUKNavigationCancelBar.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import SwiftUI

enum CancelActionType {
    case pop
    case popToRoot
}

struct TUKNavigationCancelBar: View {
    @EnvironmentObject var router: NavigationRouter
    let title: String
    let actionType: CancelActionType

    init(title: String = "", cancelActionType: CancelActionType) {
        self.title = title
        self.actionType = cancelActionType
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
                if (actionType == .pop) {
                    router.pop()
                } else {
                    router.popToRoot()
                }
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
    TUKNavigationCancelBar(title: "서비스 이용약관", cancelActionType: .pop)
}
