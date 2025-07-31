//
//  AuthTargetType.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

import Foundation
import Moya

public protocol TukTargetType: TargetType { }

public extension TukTargetType {
    var baseURL: URL {
        TukURLProvider().provide()
    }
    
    var headers: [String: String]? {
        var headers = ["Content-Type": "application/json"]
        return headers
    }
}
