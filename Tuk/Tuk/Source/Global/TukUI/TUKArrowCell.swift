//
//  TUKArrowCell.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import SwiftUI

struct TUKArrowCell<Content: View>: View {
    let action: () -> Void
    let content: Content

    init(
        action: @escaping () -> Void,
        @ViewBuilder content: () -> Content = { Spacer() }
    ) {
        self.content = content()
        self.action = action
    }

    var body: some View {
        HStack {
            content

            Spacer()

            Button(action: action) {
                Image("ic_arrow_right")
                    .resizable()
                    .frame(width: 24, height: 24)
            }
        }
    }
}

#Preview {
    TUKArrowCell(action: {})
}
