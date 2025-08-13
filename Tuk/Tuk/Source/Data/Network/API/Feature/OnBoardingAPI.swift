//
//  OnBoardingAPI.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Foundation

import Moya

enum OnBoardingAPI {
    case updateName(name: String)
}

extension OnBoardingAPI: TukTargetType {
    var path: String {
        switch self {
        case .updateName:
            return "/api/v1/onboarding"
        }
    }

    var method: Moya.Method {
        switch self {
        case .updateName:
            return .put
        }
    }

    var task: Task {
        switch self {
        case .updateName(let name):
            let params = ["name": name]
            return .requestParameters(parameters: params, encoding: JSONEncoding.default)
        }
    }
}
