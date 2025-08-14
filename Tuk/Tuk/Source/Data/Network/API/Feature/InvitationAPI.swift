//
//  InvitationAPI.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import Moya

enum InvitationAPI {
    case sendProposal(gatheringId: Int, request: InvitationProposalRequestDTO)
    case fetchInvitationPurposes
}

extension InvitationAPI: TukTargetType {
    var path: String {
        switch self {
        case .sendProposal(let gatheringId, _):
            return "/api/v1/gatherings/\(gatheringId)/proposals"
        case .fetchInvitationPurposes:
            return "/api/v1/purposes"
        }
    }

    var method: Moya.Method {
        switch self {
        case .sendProposal:
            return .post
        case .fetchInvitationPurposes:
            return .get
        }
    }

    var task: Task {
        switch self {
        case .sendProposal(_, let request):
            return .requestJSONEncodable(request)
        case .fetchInvitationPurposes:
            return .requestPlain
        }
    }
}
