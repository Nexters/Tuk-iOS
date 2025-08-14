//
//  MemberRepository.swift
//  Tuk
//
//  Created by 김수민 on 8/8/25.
//

import Moya

protocol MemberRepositoryInterface {
    func withdraw() async throws
    func fetchMe() async throws -> MemberResponseDTO
    func updateName(_ request: MemberUpdateRequestDTO) async throws -> MemberResponseDTO
}

final class MemberRepository: MemberRepositoryInterface {
    private let provider: MoyaProvider<MemberAPI>
    
    init(apiClient: BaseAPIClient) {
        self.provider = apiClient.resolve(for: MemberAPI.self)
    }
    
    func withdraw() async throws {
        _ = try await provider.asyncRequest(.withdraw, type: EmptyResponseDTO.self)
    }
    
    func fetchMe() async throws -> MemberResponseDTO {
        try await provider.asyncRequest(.fetchMe, type: MemberResponseDTO.self)
    }
    
    func updateName(_ request: MemberUpdateRequestDTO) async throws -> MemberResponseDTO {
        try await provider.asyncRequest(.updateName(request), type: MemberResponseDTO.self)
    }
}
