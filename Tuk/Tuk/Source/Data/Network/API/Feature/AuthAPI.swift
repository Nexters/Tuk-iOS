//
//  AuthAPI.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

import Moya

enum AuthAPI {
    case appleLogin(request: AppleLoginRequestDTO)
    case refreshToken(request: RefreshTokenRequestDTO)
    case updateDeviceToken(DeviceTokenUpdateRequestDTO)
}

extension AuthAPI: TukTargetType {
    var needsAuth: Bool { false }

    var path: String {
        switch self {
        case .appleLogin:
            return "/api/v1/auth/login/apple"
        case .refreshToken:
            return "/api/v1/auth/refresh"
        case .updateDeviceToken:
            return "/api/v1/device/token"
        }
    }

    var method: Moya.Method {
        return .post
    }

    var task: Task {
        switch self {
        case .appleLogin(let body):
            return .requestJSONEncodable(body)
        case .refreshToken(let body):
            return .requestJSONEncodable(body)
        case .updateDeviceToken(let body):
            return .requestJSONEncodable(body)
        }
    }
}
