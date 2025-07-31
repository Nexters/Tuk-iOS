//
//  APIResponseWrapper.swift
//  Tuk
//
//  Created by 김수민 on 7/30/25.
//

import Foundation

struct APIResponseWrapper<T: Decodable>: Decodable {
    let success: Bool
    let data: T?
    let meta: Meta?

    struct Meta: Decodable {
        let errorType: String
        let errorMessage: String
    }
}
