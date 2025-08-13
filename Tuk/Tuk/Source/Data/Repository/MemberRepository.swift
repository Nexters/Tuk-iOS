//
//  MemberRepository.swift
//  Tuk
//
//  Created by 김수민 on 8/8/25.
//

import Moya

protocol MemberRepositoryInterface {
    func withdraw() async throws
}

final class MemberRepository: MemberRepositoryInterface {
    private let provider: MoyaProvider<MemberAPI>
    
    init(apiClient: BaseAPIClient) {
        self.provider = apiClient.resolve(for: MemberAPI.self)
    }
    
    func withdraw() async throws {
        _ = try await provider.asyncRequest(.withdraw, type: EmptyResponseDTO.self)
    }
}
