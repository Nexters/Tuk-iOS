//
//  LoginView.swift
//  Tuk
//
//  Created by 김수민 on 7/24/25.
//

import SwiftUI
import AuthenticationServices

struct LoginView: View {
    @Environment(\.diContainer) private var container
    @StateObject private var viewModel: LoginViewModel
    
    init() {
        let container = AppDIContainer.shared
        self._viewModel = StateObject(wrappedValue: container.resolve())
    }

    var body: some View {
        VStack(spacing: 0) {
            TUKNavigationCancelBar()
            
            Spacer().frame(height: 45)
            
            CardStackView().frame(width: 288, height: 440)
            
            Spacer()
            
            Text("간편하게 로그인하세요")
                .font(.system(size: 14))
                .foregroundColor(.gray)
                .padding(.bottom, 19)
            
            AppleLoginButton(action: {
                Task {
                    await viewModel.tapAppleLoginButton()
                }
            })
            .padding(.horizontal, 40)
            
            Spacer().frame(height: 32)
        }.frame(maxHeight: .infinity)
    }
}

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
    LoginView()
}
