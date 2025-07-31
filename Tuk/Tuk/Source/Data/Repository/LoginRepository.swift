//
//  LoginRepository.swift
//  Tuk
//
//  Created by 김수민 on 7/30/25.
//

import AuthenticationServices
import Moya

final class LoginRepository: NSObject, LoginRepositoryInterface {
    private var continuation: CheckedContinuation<String, Error>?
    private let provider: MoyaProvider<AuthAPI>

    init(apiClient: BaseAPIClient) {
        self.provider = apiClient.resolve(for: AuthAPI.self)
    }

    func requestAppleIdentityToken() async throws -> String {
        return try await withCheckedThrowingContinuation { continuation in
            self.continuation = continuation
            let provider = ASAuthorizationAppleIDProvider()
            let request = provider.createRequest()
            request.requestedScopes = [.fullName, .email]
            let controller = ASAuthorizationController(authorizationRequests: [request])
            controller.delegate = self
            controller.presentationContextProvider = self
            controller.performRequests()
        }
    }

    func loginWithApple(idToken: String) async throws -> LoginResponseDTO {
        let deviceInfo = await DeviceInfo(
            deviceId: UIDevice.current.identifierForVendor?.uuidString ?? "unknown",
            deviceType: "iOS",
            appVersion: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "unknown",
            osVersion: UIDevice.current.systemVersion
        )
        let dto = AppleLoginRequestDTO(idToken: idToken, deviceInfo: deviceInfo)
        let responseDTO = try await provider.asyncRequest(.appleLogin(request: dto), type: LoginResponseDTO.self)
        return responseDTO
    }
}

extension LoginRepository: ASAuthorizationControllerDelegate, ASAuthorizationControllerPresentationContextProviding {
    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        if let credential = authorization.credential as? ASAuthorizationAppleIDCredential,
           let tokenData = credential.identityToken,
           let token = String(data: tokenData, encoding: .utf8) {
            continuation?.resume(returning: token)
        } else {
            continuation?.resume(throwing: NSError(domain: "AppleLoginError", code: 0))
        }
        continuation = nil
    }

    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        continuation?.resume(throwing: error)
        continuation = nil
    }

    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first { $0.isKeyWindow } ?? UIWindow()
    }
}
