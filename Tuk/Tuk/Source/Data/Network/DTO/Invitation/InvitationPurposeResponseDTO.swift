//
//  InvitationPurposetResponseDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/14/25.
//

import Foundation

struct InvitationPurposeResponseDTO: Decodable {
    let whenTags: [String]
    let whereTags: [String]
    let whatTags: [String]
}
