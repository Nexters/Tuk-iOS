//
//  OnBoardingRepository.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Moya

protocol OnBoardingRepositoryInterface {
    func updateName(name: String) async throws
}

final class OnBoardingRepository: OnBoardingRepositoryInterface {
    private let provider: MoyaProvider<OnBoardingAPI>

    init(apiClient: BaseAPIClient) {
        self.provider = apiClient.resolve(for: OnBoardingAPI.self)
    }

    func updateName(name: String) async throws {
        _ = try await provider.asyncRequest(.updateName(name: name), type: OnBoardingResponseDTO    .self)
    }
}
