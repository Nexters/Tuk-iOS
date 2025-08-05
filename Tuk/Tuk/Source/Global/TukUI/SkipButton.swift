//
//  SkipButton.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct SkipButton: View {
    var body: some View {
        Button(action: {}) {
            Text("건너뛰기")
                .font(.pretendard(.medium, size: 12))
                .foregroundColor(.gray)
                .overlay(
                    Rectangle()
                        .frame(height: 1)
                        .foregroundColor(.gray)
                    , alignment: .bottom)
        }
    }
}

#Preview {
    SkipButton()
}
