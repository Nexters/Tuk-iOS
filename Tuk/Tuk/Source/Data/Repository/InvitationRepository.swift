//
//  InvitationRepository.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Moya

protocol InvitationRepositoryInterface {
    func sendProposal(
        gatheringId: Int,
        request: InvitationProposalRequestDTO
    ) async throws -> Int
    
    func fetchInvitatioinPurposes() async throws -> InvitationPurposeResponseDTO
}

final class InvitationRepository: InvitationRepositoryInterface {
    private let provider: MoyaProvider<InvitationAPI>
    
    init(apiClient: BaseAPIClient) {
        self.provider = apiClient.resolve(for: InvitationAPI.self)
    }

    func sendProposal(gatheringId: Int,
                      request: InvitationProposalRequestDTO) async throws -> Int {
        let dto: InvitationProposalResponseDTO = try await provider.asyncRequest(.sendProposal(gatheringId: gatheringId, request: request), type: InvitationProposalResponseDTO.self)
        return dto.proposalId
    }
    
    func fetchInvitatioinPurposes() async throws -> InvitationPurposeResponseDTO {
        try await provider.asyncRequest(.fetchInvitationPurposes, type: InvitationPurposeResponseDTO.self)
    }
}
