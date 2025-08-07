//
//  TagRepository.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation
import Moya

protocol TagRepositoryInterface {
    func fetchCategoryTag() async throws -> CategoryTagResponseDTO
}

final class TagRepository: TagRepositoryInterface {
    private let provider: MoyaProvider<TagAPI>

    init(apiClient: BaseAPIClient) {
        self.provider = apiClient.resolve(for: TagAPI.self)
    }
    
    func fetchCategoryTag() async throws -> CategoryTagResponseDTO {
        let dto = try await provider.asyncRequest(.fetchCategoryTags,
                                                  type: CategoryTagResponseDTO.self)
        return dto
    }
}
