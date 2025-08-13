//
//  FetchGatheringDetailUseCase.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Foundation

protocol FetchGatheringDetailUseCaseInterface {
    func execute(id: Int) async throws -> GatheringDetailResponseDTO
}

final class FetchGatheringDetailUseCase: FetchGatheringDetailUseCaseInterface {
    private let repository: GatheringRepositoryInterface

    init(repository: GatheringRepositoryInterface) {
        self.repository = repository
    }

    func execute(id: Int) async throws -> GatheringDetailResponseDTO {
        try await repository.fetchGatheringDetail(id: id)
    }
}
