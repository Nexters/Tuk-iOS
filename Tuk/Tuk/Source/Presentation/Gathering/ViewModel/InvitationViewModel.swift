//
//  InvitationViewModel.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Foundation

class InvitationViewModel: ObservableObject {
    @Published var hasGroup: Bool = false
    @Published var suggestion: InvitationSuggestion = InvitationSuggestion()
    @Published var selectedGatheringIndex: Int? = nil
    @Published var gatherings: [Gathering] = []
    @Published var showAlert = false

    private let createInvitationUseCase: CreateInvitationUseCaseInterface
    private let fetchUserGatheringsUseCase: FetchUserGatheringsUseCaseInterface

    init(
        createInvitationUseCase: CreateInvitationUseCaseInterface, fetchUserGatheringsUseCase: FetchUserGatheringsUseCaseInterface
    ) {
        self.createInvitationUseCase = createInvitationUseCase
        self.fetchUserGatheringsUseCase = fetchUserGatheringsUseCase
    }
    
    func createInvitation() async -> Int {
        guard let index = selectedGatheringIndex, gatherings.indices.contains(index) else {
            // TODO: 에러처리
            return 0
        }
        let gatheringId = gatherings[index].id

        let purpose = InvitationPurposeDTO(
            whereTag: suggestion.whereText,
            whenTag: suggestion.whenText,
            whatTag: suggestion.whatText
        )
        let request = InvitationProposalRequestDTO(purpose: purpose)
        
        do {
            let meetId = try await createInvitationUseCase.execute(gatheringId: gatheringId, request: request)
            return meetId
        } catch {
            // TODO: 에러 처리 (로그/토스트)
            print("[Invitation] create failed:", error)
            return 0
        }
    }
    
    func fetchUserGatherings() {
        Task {
            do {
                let dto = try await fetchUserGatheringsUseCase.execute()
                let gatherings = dto.gatheringOverviews.map {
                    Gathering(id: $0.gatheringId, name: $0.gatheringName, lastNotificationTime: $0.lastPushRelativeTime)
                }
                DispatchQueue.main.async {
                    self.gatherings = gatherings
                }
            } catch {
                // TODO: 에러 처리
            }
        }
    }
    
    func disAppear() {
        selectedGatheringIndex = nil
        hasGroup = false
    }
}

struct InvitationSuggestion {
    var whenText: String = ""
    var whereText: String = ""
    var whatText: String = ""
}
