//
//  AppleLoginButton.swift
//  Tuk
//
//  Created by 김수민 on 8/1/25.
//

import SwiftUI

struct AppleLoginButton: View {
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: "applelogo")
                    .foregroundColor(.white)
                Text("Apple로 로그인")
                    .foregroundColor(.white)
                    .font(.system(size: 16, weight: .bold))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color.black)
            .cornerRadius(12)
        }
    }
}

#Preview {
    AppleLoginButton(action: {})
}
