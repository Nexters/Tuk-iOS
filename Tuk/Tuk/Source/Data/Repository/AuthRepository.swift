//
//  AuthRepository.swift
//  Tuk
//
//  Created by 김수민 on 8/14/25.
//

import Moya

protocol AuthRepositoryInterface {
    func updateDeviceToken(_ request: DeviceTokenUpdateRequestDTO) async throws
}

final class AuthRepository: AuthRepositoryInterface {
    private let provider: MoyaProvider<AuthAPI>

    init(apiClient: BaseAPIClient) {
        self.provider = apiClient.resolve(for: AuthAPI.self)
    }

    func updateDeviceToken(_ request: DeviceTokenUpdateRequestDTO) async throws {
        _ = try await provider.asyncRequest(.updateDeviceToken(request), type: DeviceTokenUpdateResponseDTO.self)
    }
}
