//
//  LoginUseCase.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

final class LoginUseCase: LoginUsecaseInterface {
    private let repository: LoginRepository
    private let tokenManager: TokenManagerInterface

    public init(repository: LoginRepository, tokenManager: TokenManagerInterface) {
        self.repository = repository
        self.tokenManager = tokenManager
    }

    func appleLogin() async throws {
        let idToken = try await repository.requestAppleIdentityToken()
        let response = try await repository.loginWithApple(idToken: idToken)

        tokenManager.save(
            accessToken: response.accessToken,
            refreshToken: response.refreshToken
        )
    }
}
