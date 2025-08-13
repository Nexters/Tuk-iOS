//
//  MemberAPI.swift
//  Tuk
//
//  Created by 김수민 on 8/8/25.
//

import Moya

enum MemberAPI {
    case withdraw
}

extension MemberAPI: TukTargetType {
    var path: String {
        switch self {
        case .withdraw:
            return "/api/v1/members"
        }
    }

    var method: Moya.Method {
        switch self {
        case .withdraw:
            return .delete
        }
    }

    var task: Task {
        switch self {
        case .withdraw:
            return .requestPlain
        }
    }
}
