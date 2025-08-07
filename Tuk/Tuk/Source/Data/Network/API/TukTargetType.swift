//
//  AuthTargetType.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

import Foundation
import Moya

public protocol TukTargetType: TargetType {
    var needsAuth: Bool { get }
}

public extension TukTargetType {
    var baseURL: URL {
        TukURLProvider().provide()
    }
    
    var needsAuth: Bool { true }

    var headers: [String: String]? {
        var headers = ["Content-Type": "application/json"]

        if needsAuth {
            let token = UserDefaultsHandler().accessToken
            headers["Authorization"] = "Bearer \(token)"
        }

        return headers
    }
}
