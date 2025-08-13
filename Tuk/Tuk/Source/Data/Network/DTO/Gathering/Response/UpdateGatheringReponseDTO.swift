//
//  UpdateGatheringReponseDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Foundation

struct UpdateGatheringReponseDTO: Decodable {
    let gatheringId: Int
    let gatheringName: String
    let intervalDays: Int
}
