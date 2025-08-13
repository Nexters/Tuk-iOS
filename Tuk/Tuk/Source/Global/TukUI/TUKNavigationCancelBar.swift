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
    @EnvironmentObject private var router: NavigationRouter

    private let title: String
    private let actionType: CancelActionType
    private let onPop: (() -> Void)?
    private let onPopToRoot: (() -> Void)?

    init(
        title: String = "",
        cancelActionType: CancelActionType,
        onPop: (() -> Void)? = nil,
        onPopToRoot: (() -> Void)? = nil
    ) {
        self.title = title
        self.actionType = cancelActionType
        self.onPop = onPop
        self.onPopToRoot = onPopToRoot
    }

    var body: some View {
        ZStack {
            HStack {
                Spacer()
                Text(title)
                    .font(.pretendard(.regular, size: 14))
                Spacer()
            }

            HStack {
                Spacer()
                Button(action: handleCancel) {
                    Image("ic_cancel")
                        .resizable()
                        .frame(width: 32, height: 32)
                }
            }
        }
        .frame(height: 56)
        .padding(.vertical, 6)
    }

    private func handleCancel() {
        switch actionType {
        case .pop:
            onPop?()
            router.pop()
        case .popToRoot:
            onPopToRoot?()
            router.popToRoot()
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        TUKNavigationCancelBar(
            title: "서비스 이용약관",
            cancelActionType: .pop
        )
        Divider()
        TUKNavigationCancelBar(
            title: "프로필 설정",
            cancelActionType: .popToRoot,
            onPopToRoot: { print("저장/정리 등 선처리") }
        )
    }
    .environmentObject(NavigationRouter())
}
