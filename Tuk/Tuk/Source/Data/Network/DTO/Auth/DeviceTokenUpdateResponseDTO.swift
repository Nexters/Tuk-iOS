//
//  DeviceTokenUpdateResponseDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/14/25.
//

import Foundation

struct DeviceTokenUpdateResponseDTO: Decodable {
    let memberId: Int
    let deviceId: String
    let deviceToken: String
    let updatedAt: Date
}
