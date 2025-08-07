//
//  CreateGatheringUseCase.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

protocol CreateGatheringUseCaseInterface {
    func execute(_ request: GatheringCreateRequestDTO) async throws
}

final class CreateGatheringUseCase: CreateGatheringUseCaseInterface {
    private let gatheringRepository: GatheringRepositoryInterface
    
    init(repository: GatheringRepositoryInterface) {
        self.gatheringRepository = repository
    }
    
    func execute(_ request: GatheringCreateRequestDTO) async throws {
        try await gatheringRepository.createGathering(request)
    }
}
