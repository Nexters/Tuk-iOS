//
//  InvitationCreatorView.swift
//  Tuk
//
//  Created by 김수민 on 8/2/25.
//

import SwiftUI

struct InvitationCreatorView: View {
    @EnvironmentObject private var router: NavigationRouter

    var body: some View {
        ZStack {
            InvitationCreatorBackground()
                .padding(.top, 30)

            VStack() {
                TUKNavigationCancelBar()
                    .padding(.trailing, 16)

                TUKTitleSectionView(title: "가볍게 제안하고\n만남을 이어가세요")
                    .padding(.leading, 20)

                Spacer()

                CardContent()
                    .frame(width: 260, height: 370)

                Spacer()
                
                TUKButton(backgroundColor: Color("PrimaryColor"), cornerRadius: 15, action: {
                    router.popToRoot()
                }) {
                    Text("제안하기")
                        .padding(.vertical, 16)
                        .foregroundColor(.white)
                        .font(.pretendard(.medium, size: 16))
                        .frame(maxWidth: .infinity)
                }
                .padding(.horizontal, 10)
                .padding(.bottom, 32)
            }
        }
    }
}

private struct CardContent: View {
    @EnvironmentObject private var router: NavigationRouter
    @State var hasGroup: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            if (hasGroup) {
                HStack() {
                    Spacer()
                    Text("다음 만남은 계획대로\n되지 않아 친구들에게")
                        .font(.notoSerifKR(.regular, size: 14))
                        .multilineTextAlignment(.trailing)
                        .foregroundColor(.gray)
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
                .padding(.horizontal, 15)
            }
            
            VStack(alignment: .leading, spacing: 15) {
                Image("invitation_card_component1")
                    .resizable()
                    .frame(width: 18, height: 15)
                    .padding(.top, 57)
                VStack(alignment: .leading, spacing: 5) {
                    Text("제주도 여행가서")
                    Text("새벽 4시까지")
                    Text("전생 이야기 나누기")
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
            .padding(.horizontal, 23)
        }
        .padding([.vertical, .horizontal], 15)
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}

private struct InvitationCreatorBackground: View {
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
