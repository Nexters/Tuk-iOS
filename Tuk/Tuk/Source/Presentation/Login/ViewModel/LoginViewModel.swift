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

    private let loginUseCase: LoginUseCase
    
    init(loginUseCase: LoginUseCase) {
        self.loginUseCase = loginUseCase
    }
    
    func tapAppleLoginButton() async {
        do {
            let result = try await loginUseCase.appleLogin()
        } catch {
            //TODO: 에러 처리 붙이기
        }
    }
}
