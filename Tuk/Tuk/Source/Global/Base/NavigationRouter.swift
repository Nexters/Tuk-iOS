//
//  NavigationRouter.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

class NavigationRouter: ObservableObject {
    @Published var path = NavigationPath()

    func push(_ route: Route) {
        path.append(route)
    }

    func pop() {
        path.removeLast()
    }

    func popToRoot() {
        path.removeLast(path.count)
    }
}

enum Route: Hashable {
    // 홈
    case home

    // 로그인
    case login

    // 마이페이지
    case myPage
    case nameSetting(mode: NameSettingMode)
    case notificationSetting
    case privacyPolicy
    case termsOfService

    // 모임 생성, 초대 관련
    case groupDetail(gatheringId: Int)
    case invitationCreator
    case invitationCreatorWithGroup
    case invitationLink
    case invitationManager(selectedIndex: Int)
    case createGroupName
    case groupKeywordInput
    case invitationGroupInput
    case lastMeetingInput
    case meetingFrequencyInput(mode: FormMode)
    case receivedInvitaionView
    case invitationSuccessView(invitationId: Int)
    
    // 웹뷰
    case receivedInvitesWeb(gatheringId: Int)
}

extension Route {
    @ViewBuilder
    var view: some View {
        switch self {
        case .home: HomeView()
                .toolbar(.hidden, for: .navigationBar)
        case .login: LoginView()
                .toolbar(.hidden, for: .navigationBar)
        case .myPage: MyPageView()
                .toolbar(.hidden, for: .navigationBar)
        case .nameSetting(let mode): NameSettingView(mode: mode)
                .toolbar(.hidden, for: .navigationBar)
        case .notificationSetting: NotificationSettingView()
                .toolbar(.hidden, for: .navigationBar)
        case .privacyPolicy: PrivacyPolicyView()
                .toolbar(.hidden, for: .navigationBar)
        case .termsOfService: TermsOfServiceView()
                .toolbar(.hidden, for: .navigationBar)
        case .groupDetail(let gatheringId): GroupDetailView(gatheringId: gatheringId)
                .toolbar(.hidden, for: .navigationBar)
        case .invitationCreator: InvitationCreatorView()
                .toolbar(.hidden, for: .navigationBar)
        case .invitationCreatorWithGroup: InvitationCreatorWithGroupView()
                .toolbar(.hidden, for: .navigationBar)
        case .invitationLink: InvitationLinkView()
                .toolbar(.hidden, for: .navigationBar)
        case .invitationManager(let selectedIndex): InvitationManagerView(selectedIndex: selectedIndex)
                .toolbar(.hidden, for: .navigationBar)
        case .createGroupName: CreateGroupNameView()
                .toolbar(.hidden, for: .navigationBar)
        case .groupKeywordInput: GroupKeywordInputView()
                .toolbar(.hidden, for: .navigationBar)
        case .invitationGroupInput: InvitationGroupInputView()
                .toolbar(.hidden, for: .navigationBar)
        case .lastMeetingInput: LastMeetingInputView()
                .toolbar(.hidden, for: .navigationBar)
        case .meetingFrequencyInput(let mode): MeetingFrequencyInputView(mode: mode)
                .toolbar(.hidden, for: .navigationBar)
        case .receivedInvitaionView: ReceivedInvitaionView()
                .toolbar(.hidden, for: .navigationBar)
        case .invitationSuccessView(let invitationId): InvitationSuccessView(invitationId: invitationId)
                .toolbar(.hidden, for: .navigationBar)
        case .receivedInvitesWeb(gatheringId: let gatheringId):
            ReceivedInvitesWebView(gatheringId: gatheringId)
                .toolbar(.hidden, for: .navigationBar)
        }
    }
}
