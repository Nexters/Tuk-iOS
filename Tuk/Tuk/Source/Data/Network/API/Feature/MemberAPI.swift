//
//  MemberAPI.swift
//  Tuk
//
//  Created by 김수민 on 8/8/25.
//

import Moya

enum MemberAPI {
    case withdraw
    case fetchMe
    case updateName(MemberUpdateRequestDTO)
}

extension MemberAPI: TukTargetType {
    var path: String {
        switch self {
        case .withdraw, .updateName:
            return "/api/v1/members"
        case .fetchMe:
            return "/api/v1/members/me"
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .withdraw:
            return .delete
        case .fetchMe:
            return .get
        case .updateName:
            return .patch
        }
    }
    
    var task: Task {
        switch self {
        case .withdraw, .fetchMe:
            return .requestPlain
        case .updateName(let body):
            return .requestJSONEncodable(body)
        }
    }
}
