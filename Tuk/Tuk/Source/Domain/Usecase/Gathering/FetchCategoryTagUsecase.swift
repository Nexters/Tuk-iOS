//
//  FetchCategoryTagUsecase.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

protocol FetchCategoryTagUseCaseInterface {
    func execute() async throws -> CategoryTagResponseDTO
}

final class FetchCategoryTagUseCase: FetchCategoryTagUseCaseInterface {
    private let tagRepository: TagRepositoryInterface

    init(repository: TagRepositoryInterface) {
        self.tagRepository = repository
    }

    func execute() async throws -> CategoryTagResponseDTO {
        return try await tagRepository.fetchCategoryTag()
    }
}
