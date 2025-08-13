//
//  InvitationProposalRequestDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

struct InvitationProposalRequestDTO: Encodable {
    let purpose: InvitationPurposeDTO
}

struct InvitationPurposeDTO: Encodable {
    let whereTag: String
    let whenTag: String
    let whatTag: String
}
