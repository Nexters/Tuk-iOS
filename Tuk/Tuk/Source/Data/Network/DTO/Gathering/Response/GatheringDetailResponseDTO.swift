//
//  GatheringDetailResponseDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

struct GatheringDetailResponseDTO: Decodable {
    let gatheringId: Int
    let gatheringName: String
    let lastNotificationRelativeTime: String
    let sentProposalCount: Int
    let receivedProposalCount: Int
    let members: [MemberDTO]

    func toDomain() -> GatheringDetail {
        GatheringDetail(
            id: gatheringId,
            name: gatheringName,
            lastNotificationTime: lastNotificationRelativeTime,
            sentProposalCount: sentProposalCount,
            receivedProposalCount: receivedProposalCount,
            members: members.map { $0.toDomain() }
        )
    }
}

struct MemberDTO: Decodable {
    let memberId: Int
    let memberName: String

    func toDomain() -> Member {
        Member(id: memberId, name: memberName)
    }
}
