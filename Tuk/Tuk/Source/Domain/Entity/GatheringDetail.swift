//
//  GatheringDetail.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

struct GatheringDetail {
    let id: Int
    let name: String
    let lastNotificationTime: String
    let sentProposalCount: Int
    let receivedProposalCount: Int
    let members: [Member]
}

struct Member {
    let id: Int
    let name: String
}
