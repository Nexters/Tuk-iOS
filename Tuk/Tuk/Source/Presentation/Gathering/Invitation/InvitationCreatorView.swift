//
//  InvitationCreatorView.swift
//  Tuk
//
//  Created by 김수민 on 8/2/25.
//

import SwiftUI

struct InvitationCreatorView: View {
    @EnvironmentObject private var router: NavigationRouter
    @ObservedObject var invitationViewModel: InvitationViewModel

    init() {
        let container = AppDIContainer.shared
        self._invitationViewModel = ObservedObject(wrappedValue: container.resolve())
    }

    var body: some View {
        ZStack {
            InvitationCreatorBackground()
                .padding(.top, 30)

            VStack() {
                TUKNavigationCancelBar(cancelActionType: .pop)
                    .padding(.trailing, 16)

                TUKTitleSectionView(title: "가볍게 제안하고\n만남을 이어가세요",
                                    subtitle: "만남 제안은 익명으로 전달돼요.\n그러니 부담 갖지 말고 제안해 보세요.")
                    .padding(.leading, 20)

                Spacer()

                CardContent(invitationViewModel: invitationViewModel)
                    .frame(width: 260, height: 370)

                Spacer()

                let isNotClicked = !invitationViewModel.hasGroup
                let buttonColor = isNotClicked ? Color(.systemGray4) : Color("PrimaryColor")

                TUKButton(backgroundColor: buttonColor, cornerRadius: 15, action: {
                    Task {
                        await invitationViewModel.createInvitation()
                        NotificationCenter.default.post(name: .showToast, object: "제안이 성공적으로 생성되었습니다!")
                        router.popToRoot()
                    }
                }) {
                    Text("제안하기")
                        .padding(.vertical, 16)
                        .foregroundColor(.white)
                        .font(.pretendard(.medium, size: 16))
                        .frame(maxWidth: .infinity)
                }
                .disabled(isNotClicked)
                .padding(.horizontal, 10)
                .padding(.bottom, 32)
            }
        }
        .onAppear {
            invitationViewModel.fetchUserGatherings()
        }
        .onDisappear() {
            invitationViewModel.disAppear()
        }
    }
}

private struct CardContent: View {
    @EnvironmentObject private var router: NavigationRouter
    @ObservedObject var invitationViewModel: InvitationViewModel

    var body: some View {
        VStack(spacing: 0) {
            if (invitationViewModel.hasGroup) {
                HStack() {
                    Spacer()
                    HStack(alignment: .top, spacing: 8) {
                        let name = invitationViewModel.gatherings[invitationViewModel.selectedGatheringIndex ?? 0].name
                        Text("\(name)에게")
                            .font(.notoSerifKR(.regular, size: 14))
                            .lineLimit(nil)
                            .fixedSize(horizontal: false, vertical: true)
                            .foregroundColor(.gray)
                        Button(action: {
                            invitationViewModel.hasGroup = false
                            invitationViewModel.selectedGatheringIndex = nil
                        }) {
                            Image("ic_cancel")
                                .resizable()
                                .frame(width: 20, height: 20)
                        }
                    }
                    .padding(8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(style: StrokeStyle(lineWidth: 1, dash: [5]))
                            .foregroundColor(.gray)
                    )
                }
            } else {
                Button(action: {
                    router.push(.invitationGroupInput)
                }) {
                    HStack(spacing: 4) {
                        Image("ic_add_gray")
                            .resizable()
                            .frame(width: 20, height: 20)
                        Text("모임 선택")
                            .font(.pretendard(.regular, size: 12))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(style: StrokeStyle(lineWidth: 1, dash: [5]))
                            .foregroundColor(.gray)
                    )
                }
            }
            
            VStack(alignment: .leading, spacing: 15) {
                Image("invitation_card_component1")
                    .resizable()
                    .frame(width: 18, height: 15)
                    .padding(.top, 57)
                VStack(alignment: .leading, spacing: 5) {
                    Text(invitationViewModel.suggestion.whereText)
                    Text(invitationViewModel.suggestion.whenText)
                    Text(invitationViewModel.suggestion.whatText)
                }
                Text("어때")
            }
            .font(.notoSerifKR(.medium, size: 16))

            Spacer()

            HStack() {
                Text("연락이")
                Spacer()
                Text("뜸해진 우리")
            }
            .font(.notoSerifKR(.regular, size: 12))
            .foregroundColor(Color(.gray))
        }
        .padding(15)
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}

struct InvitationCreatorBackground: View {
    var body: some View {
        GeometryReader { geometry in
            Image("invitaion_background")
                .resizable()
                .scaledToFill()
                .frame(width: geometry.size.width * 2, height: geometry.size.height * 1.6)
                .offset(x: -geometry.size.width * 0.5,
                        y: -geometry.size.height * 0.2)
                .ignoresSafeArea()
        }
    }
}

#Preview {
    InvitationCreatorView()
}
