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
}

extension AuthAPI: TukTargetType {
    var needsAuth: Bool { false }

    var path: String {
        switch self {
        case .appleLogin:
            return "/api/v1/auth/login/apple"
        case .refreshToken:
            return "/api/v1/auth/refresh"
        }
    }

    var method: Moya.Method {
        return .post
    }

    var task: Task {
        switch self {
        case .appleLogin(let request):
            let body = request
            return .requestJSONEncodable(body)
        case .refreshToken(let request):
            let body = request
            return .requestJSONEncodable(body)
        }
    }
}
