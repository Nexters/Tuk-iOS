//
//  TUKArrowCell.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import SwiftUI

struct TUKArrowCell<Content: View>: View {
    let action: () -> Void
    let iconSize: Int
    let content: Content

    init(
        action: @escaping () -> Void,
        iconSize: Int = 0,
        @ViewBuilder content: () -> Content = { Spacer() }
    ) {
        self.content = content()
        self.iconSize = iconSize
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 0) {
                content
                Spacer()
                Image("ic_arrow_right")
                    .resizable()
                    .frame(width: CGFloat(iconSize), height: CGFloat(iconSize))
            }
        }
    }
}

#Preview {
    TUKArrowCell(action: {}, iconSize: 24)
}
