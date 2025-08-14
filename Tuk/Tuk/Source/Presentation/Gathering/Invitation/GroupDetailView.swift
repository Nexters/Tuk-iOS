//
//  GroupDetailView.swift
//  Tuk
//
//  Created by 김수민 on 8/2/25.
//

import SwiftUI

struct GroupDetailView: View {
    @EnvironmentObject private var router: NavigationRouter
    @ObservedObject var viewModel: GroupDetailViewModel

    public let gatheringId: Int

    init(gatheringId: Int) {
        let container = AppDIContainer.shared
        self._viewModel = ObservedObject(wrappedValue: container.resolve())
        self.gatheringId = gatheringId
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                TUKNavigationBackBar(title: "모임 상세")
                
                VStack(spacing: 0) {
                    TitleSection(
                        title: viewModel.detail?.name ?? "",
                        action: {
                            router.push(.meetingFrequencyInput(mode: .edit))
                        }
                    )
                    
                    LastNotificationSection(
                        timeText: viewModel.detail?.lastNotificationTime ?? "",
                        action: {
                            router.push(.invitationCreatorWithGroup)
                        }
                    )
                    .padding(.top, 86)
                    
                    Divider()
                        .padding(.vertical, 13)
                    
                    InvitationSection(
                        sentCount: viewModel.detail?.sentProposalCount ?? 0,
                        receivedCount: viewModel.detail?.receivedProposalCount ?? 0,
                        sendAction: {
                            router.push(.receivedInvitesWeb(gatheringId: viewModel.detail?.id ?? 0))
                        },
                        receiveAction: {
                            router.push(.receivedInvitesWeb(gatheringId: viewModel.detail?.id ?? 0))
                        }
                    )
                    
                    InviteMemberSection(
                        members: viewModel.detail?.members ?? [],
                        action: {
                            router.push(.invitationLink)
                        }
                    )
                    .padding(.top, 30)
                    
                    Spacer()
                }
                .padding(.horizontal, 20)
            }
            .onAppear {
                viewModel.fetchDetail(id: gatheringId)
            }
        }
    }
}

private struct TitleSection: View {
    let title: String
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text(title)
                .font(.notoSerifKR(.medium, size: 22))
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)

            Button(action: action) {
                HStack(spacing: 2) {
                    Image("ic_setting")
                        .resizable()
                        .frame(width: 20, height: 20)
                    Text("모임 주기 설정")
                        .font(.pretendard(.regular, size: 14))
                        .foregroundColor(.gray)
                }
            }
        }
    }
}

private struct LastNotificationSection: View {
    let timeText: String
    let action: () -> Void

    var body: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading) {
                Text("마지막 알림")
                    .font(.notoSerifKR(.regular, size: 14))
                    .foregroundColor(.gray)
                Text(timeText)
                    .font(.notoSerifKR(.medium, size: 22))
            }

            Spacer()

            TUKPrimaryButton(text: "툭, 제안하기", action: action)
        }
    }
}

private struct InvitationSection: View {
    let sentCount: Int
    let receivedCount: Int
    let sendAction: () -> Void
    let receiveAction: () -> Void

    var body: some View {
        VStack(spacing: 13) {
            TUKArrowCell(action: { sendAction() }, iconSize: 20) {
                HStack() {
                    Text("보낸 초대장")
                    Spacer()
                    Text("\(sentCount)")
                }
                .font(.pretendard(.medium, size: 14))
                .foregroundColor(.black)
            }
            
            TUKArrowCell(action: { receiveAction() }, iconSize: 20) {
                HStack() {
                    Text("받은 초대장")
                    Spacer()
                    Text("\(receivedCount)")
                }
                .font(.pretendard(.medium, size: 14))
                .foregroundColor(.black)
            }
        }
    }
}

private struct InviteMemberSection: View {
    let members: [Member]
    let action: () -> Void

    var body: some View {
        VStack(spacing: 13) {
            Button(action: action) {
                HStack(spacing: 5) {
                    Image("ic_plus")
                        .resizable()
                        .frame(width: 20, height: 20)
                    Text("멤버 초대")
                        .foregroundColor(.black)
                        .font(.pretendard(.regular, size: 14))
                }
            }
            
            Divider()
            
            MemberList(members: members)
        }
        .padding([.horizontal, .vertical], 20)
        .background(Color(.systemGray6))
        .cornerRadius(20)
    }
}

private struct MemberList: View {
    let members: [Member]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("멤버 \(members.count)")
                .font(.notoSerifKR(.regular, size: 14))
                .foregroundColor(.gray)

            ForEach(Array(members.enumerated()), id: \.element.id) { index, member in
                HStack() {
                    Text(member.name)
                        .font(.pretendard(.regular, size: 16))
                    if (index == 0) {
                        Text("나")
                            .font(.pretendard(.medium, size: 10))
                            .padding(.horizontal, 5)
                            .padding(.vertical, 3)
                            .background(Color(.systemGray4))
                            .cornerRadius(100)
                    }
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    GroupDetailView(gatheringId: 0)
}
