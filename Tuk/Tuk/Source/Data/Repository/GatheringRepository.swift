//
//  GatheringRepository.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation
import Moya

protocol GatheringRepositoryInterface {
    func fetchUserGatherings() async throws -> MyGatheringsResponseDTO
    func createGathering(_ request: GatheringCreateRequestDTO) async throws
    func fetchGatheringDetail(id: Int) async throws -> GatheringDetailResponseDTO
    func joinGathering(id: Int) async throws
    func updateGathering(id: Int, request: GatheringUpdateRequestDTO) async throws
}

final class GatheringRepository: GatheringRepositoryInterface {
    private let provider: MoyaProvider<GatheringAPI>

    init(apiClient: BaseAPIClient) {
        self.provider = apiClient.resolve(for: GatheringAPI.self)
    }

    func fetchUserGatherings() async throws -> MyGatheringsResponseDTO {
        let responseDTO = try await provider.asyncRequest(.fetchMyGatherings, type: MyGatheringsResponseDTO.self)
        return responseDTO
    }
    
    func createGathering(_ request: GatheringCreateRequestDTO) async throws {
        _ = try await provider.asyncRequest(.createGathering(request), type: GatheringCreateResponseDTO.self)
    }

    func fetchGatheringDetail(id: Int) async throws -> GatheringDetailResponseDTO {
        let dto = try await provider.asyncRequest(.fetchGatheringDetail(id: id), type: GatheringDetailResponseDTO.self)
        return dto
    }

    func joinGathering(id: Int) async throws {
        _ = try await provider.asyncRequest(.joinGathering(id: id), type: GatheringJoinResponseDTO.self)
    }

    func updateGathering(id: Int, request: GatheringUpdateRequestDTO) async throws {
        _ = try await provider.asyncRequest(.updateGathering(id: id, request: request), type: UpdateGatheringReponseDTO.self)
    }
}
