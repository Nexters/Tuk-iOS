//
//  HomeViewModel.swift
//  Tuk
//
//  Created by 김수민 on 7/20/25.
//

import SwiftUI

class HomeViewModel: ObservableObject {
    // MARK: View Design
    @Published var currentOffsetY: CGFloat = 0
    @Published var modalHeight: ModalHeight = .low
    
    // MARK: View State
    @Published var isLoggedIn: Bool = true
    
    // MARK: View Data
    @Published var gatherings: [Gathering] = []

    let fetchUserGatheringsUseCase: FetchUserGatheringsUseCaseInterface

    init(fetchUserGatheringsUseCase: FetchUserGatheringsUseCaseInterface) {
        self.fetchUserGatheringsUseCase = fetchUserGatheringsUseCase
    }

    func fetchUserGatherings() {
        Task {
            do {
                let dto = try await fetchUserGatheringsUseCase.execute()
                let gatherings = dto.gatheringOverviews.map {
                    Gathering(id: $0.gatheringId, name: $0.gatheringName, lastNotificationTime: $0.lastNotificationRelativeTime)
                }
                DispatchQueue.main.async {
                    self.gatherings = gatherings
                }
            } catch {
                // TODO: 에러 처리
            }
        }
    }
}

extension HomeViewModel {
    func handleDragEnded(value: DragGesture.Value, geometry: GeometryProxy) {
        let dragThreshold = geometry.size.height * 0.2
        if value.translation.height < -dragThreshold {
            modalHeight = .middle
        } else if value.translation.height > dragThreshold {
            modalHeight = .low
        }
    }

    func calculateNextModalHeight(from current: ModalHeight, translation: CGFloat, geometry: GeometryProxy) -> ModalHeight {
        let threshold = geometry.size.height * 0.15
        if translation < -threshold {
            return .middle
        } else if translation > threshold {
            return .low
        } else {
            return current
        }
    }
}
