//
//  LoginViewModel.swift
//  Tuk
//
//  Created by 김수민 on 7/24/25.
//

import AuthenticationServices
import SwiftUI

class LoginViewModel: NSObject, ObservableObject {
    @Published var didTapLoginButton: Bool = false
    @Published var isLoginSuccess: Bool = false

    private let loginUseCase: LoginUsecaseInterface

    init(loginUseCase: LoginUsecaseInterface) {
        self.loginUseCase = loginUseCase
    }

    func tapAppleLoginButton() async {
        do {
            try await loginUseCase.appleLogin()
            DispatchQueue.main.async {
                self.isLoginSuccess = true
            }
        } catch {
            // TODO: 에러 처리
        }
    }
}
