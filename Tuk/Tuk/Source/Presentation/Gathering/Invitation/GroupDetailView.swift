//
//  GroupDetailView.swift
//  Tuk
//
//  Created by 김수민 on 8/2/25.
//

import SwiftUI

struct GroupDetailView: View {
    @EnvironmentObject private var router: NavigationRouter

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                TUKNavigationBackBar(title: "모임 상세")
                
                VStack(spacing: 0) {
                    TitleSection(action: {
                        router.push(.meetingFrequencyInput(mode: .edit))
                    })
                    
                    LastNotificationSection(action: {
                        router.push(.invitationCreatorWithGroup)
                    })
                        .padding(.top, 86)
                    
                    Divider()
                        .padding(.vertical, 13)
                    
                    InvitationSection(sendAction: {
                        router.push(.invitationManager(selectedIndex: 0))
                    }, receiveAction: {
                        router.push(.invitationManager(selectedIndex: 1))
                    })
                    
                    InviteMemberSection(action: {
                        router.push(.invitationLink)
                    })
                    .padding(.top, 30)
                    
                    Spacer()
                }
                .padding(.horizontal, 20)
            }
        }
    }
}

private struct TitleSection: View {
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("다음만남은\n계획대로 되지 않아")
                .font(.notoSerifKR(.medium, size: 22))
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity,  alignment: .leading)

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
    let action: () -> Void

    var body: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading) {
                Text("마지막 알림")
                    .font(.notoSerifKR(.regular, size: 14))
                    .foregroundColor(.gray)
                Text("3달 전")
                    .font(.notoSerifKR(.medium, size: 22))
            }

            Spacer()

            TUKPrimaryButton(text: "툭, 제안하기", action: action)
        }
    }
}

private struct InvitationSection: View {
    let sendAction: () -> Void
    let receiveAction: () -> Void

    var body: some View {
        VStack(spacing: 13) {
            TUKArrowCell(action: {sendAction()}, iconSize: 20) {
                HStack() {
                    Text("보낸 초대장")
                    Spacer()
                    Text("99")
                }
                .font(.pretendard(.medium, size: 14))
                .foregroundColor(.black)
            }
            
            TUKArrowCell(action: {receiveAction()}, iconSize: 20) {
                HStack() {
                    Text("받은 초대장")
                    Spacer()
                    Text("99")
                }
                .font(.pretendard(.medium, size: 14))
                .foregroundColor(.black)
            }
        }
    }
}

private struct InviteMemberSection: View {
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
            
            MemberList()
        }
        .padding([.horizontal, .vertical], 20)
        .background(Color(.systemGray6))
        .cornerRadius(20)
    }
}

private struct MemberList: View {
    private let memberList: [String] = ["정석준", "이준우", "김준식"]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("멤버 3")
                .font(.notoSerifKR(.regular, size: 14))
                .foregroundColor(.gray)

            ForEach(Array(memberList.enumerated()), id: \.element) { index, member in
                HStack() {
                    Text(member)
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
    GroupDetailView()
}
