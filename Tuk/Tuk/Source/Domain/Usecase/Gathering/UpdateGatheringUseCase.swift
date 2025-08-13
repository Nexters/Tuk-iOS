//
//  UpdateGatheringUseCase.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Foundation

protocol UpdateGatheringUseCaseInterface {
    func execute(id: Int, intervalDays: Int) async throws
}

final class UpdateGatheringUseCase: UpdateGatheringUseCaseInterface {

    private let gatheringRepository: GatheringRepositoryInterface
    
    init(repository: GatheringRepositoryInterface) {
        self.gatheringRepository = repository
    }
    
    func execute(id: Int, intervalDays: Int) async throws {
        try await gatheringRepository.updateGathering(id: id, request: GatheringUpdateRequestDTO(gatheringIntervalDays: intervalDays))
    }
}
