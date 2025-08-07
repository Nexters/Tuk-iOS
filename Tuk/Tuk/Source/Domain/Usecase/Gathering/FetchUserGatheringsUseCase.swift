//
//  FetchUserGatheringsUseCase.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

protocol FetchUserGatheringsUseCaseInterface {
    func execute() async throws -> MyGatheringsResponseDTO
}

final class FetchUserGatheringsUseCase: FetchUserGatheringsUseCaseInterface {
    private let repository: GatheringRepositoryInterface

    init(repository: GatheringRepositoryInterface) {
        self.repository = repository
    }

    func execute() async throws -> MyGatheringsResponseDTO {
        try await repository.fetchUserGatherings()
    }
}
