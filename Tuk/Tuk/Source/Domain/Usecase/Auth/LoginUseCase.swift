//
//  LoginUseCase.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

final class LoginUseCase: LoginUsecaseInterface {
    private let repository: LoginRepositoryInterface
    private let tokenManager: TokenManagerInterface

    public init(repository: LoginRepositoryInterface, tokenManager: TokenManagerInterface) {
        self.repository = repository
        self.tokenManager = tokenManager
    }

    func appleLogin() async throws {
        let idToken = try await repository.requestAppleIdentityToken()
        let response = try await repository.loginWithApple(idToken: idToken)

        UserDefaultsHandler().memberId = response.memberId
        UserDefaultsHandler().isFirstLogin = response.isFirstLogin

        tokenManager.save(
            accessToken: response.accessToken,
            refreshToken: response.refreshToken
        )
    }
}
