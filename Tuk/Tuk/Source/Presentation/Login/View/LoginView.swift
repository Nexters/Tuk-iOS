//
//  LoginView.swift
//  Tuk
//
//  Created by 김수민 on 7/24/25.
//

import SwiftUI
import AuthenticationServices

struct LoginView: View {
    @EnvironmentObject var router: NavigationRouter
    @EnvironmentObject var session: SessionManager
    @StateObject private var viewModel: LoginViewModel
    
    init() {
        let container = AppDIContainer.shared
        self._viewModel = StateObject(wrappedValue: container.resolve())
    }

    var body: some View {
        ZStack() {
            LoginBackground()
                .padding(.top, 30)

            VStack(spacing: 0) {
                TUKNavigationCancelBar(cancelActionType: .pop)
                    .padding(.horizontal, 20)
                
                Image("tuk_title")
                    .resizable()
                    .frame(width: 142, height: 70)
                    .foregroundColor(.black)
                    .padding(.top, 17)
                
                Spacer()
                
                CardStackView()
                    .padding(.top, 60)
                
                Spacer()
                
                Text("간편하게 로그인하세요")
                    .font(.pretendard(.regular, size: 12))
                    .foregroundColor(.gray)
                    .padding(.bottom, 19)
                
                AppleLoginButton(action: {
                    Task {
                        await viewModel.tapAppleLoginButton()
                        if (UserDefaultsHandler().isFirstLogin) {
                            router.push(.nameSetting(mode: .onBoarding))
                        } else {
                            session.startSession()
                            router.push(.home)
                        }
                    }
                })
                .padding(.horizontal, 40)
                .padding(.bottom, 20)
            }
            .frame(maxHeight: .infinity)
        }
    }
}

struct LoginBackground: View {
    var body: some View {
        GeometryReader { geometry in
            ZStack() {
                Image("login_background_out_layer")
                    .resizable()
                    .scaledToFill()
                Image("login_background_inner_layer")
                    .resizable()
                    .frame(width: 247, height: 247)
                    .padding(.leading, geometry.size.width / 2)
            }
        }
    }
}

#Preview {
    LoginView()
}
