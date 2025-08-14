//
//  MemberResponseDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/14/25.
//

struct MemberResponseDTO: Decodable {
    let memberId: Int
    let email: String
    let name: String
}
