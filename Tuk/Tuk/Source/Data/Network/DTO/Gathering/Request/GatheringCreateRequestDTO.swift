//
//  GatheringCreateRequestDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

struct GatheringCreateRequestDTO: Encodable {
    var gatheringName: String
    var gatheringIntervalDays: Int
    var tagIds: [Int]
}
