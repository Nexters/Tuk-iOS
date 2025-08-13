//
//  GroupDetailViewModel.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Foundation

class GroupDetailViewModel: ObservableObject {
    @Published var detail: GatheringDetail?

    private let fetchGatheringDetailsUseCase: FetchGatheringDetailUseCaseInterface
    private let updateGatheringUseCase: UpdateGatheringUseCaseInterface

    init(fetchGatheringDetailsUseCase: FetchGatheringDetailUseCaseInterface,
         updateGatheringUseCase: UpdateGatheringUseCaseInterface) {
        self.fetchGatheringDetailsUseCase = fetchGatheringDetailsUseCase
        self.updateGatheringUseCase = updateGatheringUseCase
    }
    
    func fetchDetail(id: Int) {
        Task {
            do {
                let response = try await fetchGatheringDetailsUseCase.execute(id: id)
                DispatchQueue.main.async {
                    self.detail = response.toDomain()
                }
            } catch {
                // TODO: 에러 처리
                print("모임 상세 조회 실패: \(error)")
            }
        }
    }
    
    func updateGathering(intervalDays: Int) async {
        guard let detail = detail else { return }
        do {
            try await updateGatheringUseCase.execute(id: detail.id, intervalDays: intervalDays)
        } catch {
            //TODO: 에러처리
        }
    }
}
