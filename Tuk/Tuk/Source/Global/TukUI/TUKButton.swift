//
//  TUKButton.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct TUKButton<Content: View>: View {
    let strokeColor: Color?
    let backgroundColor: Color?
    let cornerRadius: CGFloat
    let action: () -> Void
    let content: Content

    init(
        strokeColor: Color? = nil,
        backgroundColor: Color? = nil,
        cornerRadius: CGFloat = 8,
        action: @escaping () -> Void,
        @ViewBuilder content: () -> Content
    ) {
        self.strokeColor = strokeColor
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
        self.action = action
        self.content = content()
    }

    var body: some View {
        Button(action: action) {
            content
                .buttonStyle(.plain)
                .background(backgroundColor ?? Color.clear)
                .cornerRadius(cornerRadius)
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(strokeColor ?? Color.clear, lineWidth: strokeColor == nil ? 0 : 1)
                )
        }
    }
}

#Preview {
    TUKButton(backgroundColor: .black, cornerRadius: 15,
              action: {},
              content: {
        Text("다음")
            .foregroundColor(.white)
            .font(.system(size: 16))
            .frame(maxWidth: .infinity)
            .padding(.vertical,16)
    })
}
