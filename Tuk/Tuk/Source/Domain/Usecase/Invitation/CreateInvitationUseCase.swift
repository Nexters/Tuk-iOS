//
//  CreateInvitationUseCase.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Foundation

protocol CreateInvitationUseCaseInterface {
    func execute(gatheringId: Int, request: InvitationProposalRequestDTO) async throws -> Int
}

final class CreateInvitationUseCase: CreateInvitationUseCaseInterface {
    private let invitationRepository: InvitationRepositoryInterface
    
    init(repository: InvitationRepositoryInterface) {
        self.invitationRepository = repository
    }
    
    func execute(gatheringId: Int, request: InvitationProposalRequestDTO) async throws -> Int {
        try await invitationRepository.sendProposal(gatheringId: gatheringId, request: request)
    }
}
