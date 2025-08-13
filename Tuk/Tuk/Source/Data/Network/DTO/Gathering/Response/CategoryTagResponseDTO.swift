//
//  CategoryTagResponseDTO.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

struct CategoryTagResponseDTO: Decodable {
    let categories: [CategoryDTO]
}

struct CategoryDTO: Decodable {
    let categoryName: String
    let tags: [TagDTO]
}

struct TagDTO: Decodable, Hashable, Identifiable {
    let id: Int
    let name: String
}
