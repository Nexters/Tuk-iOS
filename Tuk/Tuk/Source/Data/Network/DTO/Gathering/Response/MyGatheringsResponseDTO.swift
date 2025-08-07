//
//  MyGatheringsResponseDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

struct MyGatheringsResponseDTO: Decodable {
    let totalCount: Int
    let gatheringOverviews: [GatheringDTO]
}

struct GatheringDTO: Decodable {
    let gatheringId: Int
    let gatheringName: String
    let lastNotificationRelativeTime: String
    
    func toDomain() -> Gathering {
        return Gathering(
            id: gatheringId,
            name: gatheringName,
            lastNotificationTime: lastNotificationRelativeTime
        )
    }
}
