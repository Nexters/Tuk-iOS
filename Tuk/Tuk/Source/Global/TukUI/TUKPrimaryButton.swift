//
//  TUKPrimaryButton.swift
//  Tuk
//
//  Created by 김수민 on 8/2/25.
//

import SwiftUI

struct TUKPrimaryButton: View {
    public let text: String
    public let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Text(text)
                    .font(.pretendard(.medium, size: 14))
                    .foregroundColor(.white)
                Image(systemName: "arrow.right.circle.fill")
                    .foregroundColor(.white)
                    .frame(width: 16, height: 16)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 10)
            .background(
                Color("PrimaryColor")
            )
            .cornerRadius(100)
        }
    }
}

#Preview {
    TUKPrimaryButton(text: "툭 찔러만 봐", action: {})
}
