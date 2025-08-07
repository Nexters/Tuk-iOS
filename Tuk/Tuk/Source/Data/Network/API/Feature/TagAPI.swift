//
//  TagAPI.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Moya

enum TagAPI {
    case fetchCategoryTags
}

extension TagAPI: TukTargetType {
    var needsAuth: Bool { false }

    var path: String {
        switch self {
        case .fetchCategoryTags:
            return "/api/v1/tags"
        }
    }

    var method: Moya.Method {
        return .get
    }

    var task: Task {
        switch self {
        case .fetchCategoryTags:
            return .requestPlain
        }
    }
}
