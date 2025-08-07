//
//  GroupKeywordInputViewModel.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

class GroupKeywordInputViewModel: ObservableObject {
    private let fetchCategoryTagUseCase: FetchCategoryTagUseCaseInterface
    private let createGatheringUseCase: CreateGatheringUseCaseInterface
    
    @Published var categoryTags: [CategoryDTO] = []
    @Published var selectedTagIdsByCategory: [String: Set<Int>] = [:]
    @Published var gathering: GatheringCreateRequestDTO = GatheringCreateRequestDTO(gatheringName: "", gatheringIntervalDays: 0, tagIds: [])
    
    init(
        fetchCategoryTagUseCase: FetchCategoryTagUseCaseInterface,
        createGatheringUseCase: CreateGatheringUseCaseInterface
    ) {
        self.fetchCategoryTagUseCase = fetchCategoryTagUseCase
        self.createGatheringUseCase = createGatheringUseCase
    }
    
    func fetchCategoryTags() async {
        Task {
            do {
                let dto = try await fetchCategoryTagUseCase.execute()
                DispatchQueue.main.async {
                    self.categoryTags = dto.categories
                }
            } catch {
                //TODO: 에러처리
            }
        }
    }

    func createGathering(request: GatheringCreateRequestDTO) async {
        do {
            try await createGatheringUseCase.execute(request)
        } catch {
            //TODO: 에러처리
        }
    }
}
