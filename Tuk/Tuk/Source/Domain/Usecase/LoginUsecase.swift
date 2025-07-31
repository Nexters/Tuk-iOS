//
//  LoginUseCase.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

final class LoginUseCase: LoginUsecaseInterface {
    private let repository: LoginRepository

    public init(repository: LoginRepository) {
        self.repository = repository
    }

    func appleLogin() async throws {
        let idToken = try await repository.requestAppleIdentityToken()
        let response = try await repository.loginWithApple(idToken: idToken)
        // TODO: Token 저장
    }
}
