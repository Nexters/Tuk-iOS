//
//  GatheringNameResponseDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/14/25.
//

import Foundation

struct GatheringNameResponseDTO: Decodable {
    let success: Bool
    let data: DataClass
    let meta: Meta?

    struct DataClass: Decodable {
        let gatheringId: Int
        let gatheringName: String
    }
    struct Meta: Decodable {
        let errorType: String?
        let errorMessage: String?
    }
}
