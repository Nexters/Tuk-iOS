//
//  LoginResponseDTO.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import Foundation

struct LoginResponseDTO: Decodable {
    let memberId: Int
    let accessToken: String
    let refreshToken: String
    let isFirstLogin: Bool
}
