//
//  GatheringAPI.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Moya

enum GatheringAPI {
    case fetchMyGatherings
    case createGathering(GatheringCreateRequestDTO)
    case fetchGatheringDetail(id: Int)
    case joinGathering(id: Int)
    case updateGathering(id: Int, request: GatheringUpdateRequestDTO)
    case fetchGatheringName(id: Int)
}

extension GatheringAPI: TukTargetType {
    var path: String {
        switch self {
        case .fetchMyGatherings, .createGathering:
            return "/api/v1/gatherings"
        case .fetchGatheringDetail(let id), .joinGathering(let id):
            return "/api/v1/gatherings/\(id)/members"
        case .updateGathering(let id, _):
            return "/api/v1/gatherings/\(id)"
        case .fetchGatheringName(let id):
            return "/api/v1/gatherings/\(id)/name"
        }
    }

    var method: Moya.Method {
        switch self {
        case .fetchMyGatherings, .fetchGatheringDetail, .fetchGatheringName:
            return .get
        case .createGathering, .joinGathering:
            return .post
        case .updateGathering:
            return .patch
        }
    }

    var task: Task {
        switch self {
        case .fetchMyGatherings, .fetchGatheringDetail, .joinGathering, .fetchGatheringName:
            return .requestPlain
        case .createGathering(let dto):
            return .requestJSONEncodable(dto)
        case .updateGathering(_, let dto):
            return .requestJSONEncodable(dto)
        }
    }
}
