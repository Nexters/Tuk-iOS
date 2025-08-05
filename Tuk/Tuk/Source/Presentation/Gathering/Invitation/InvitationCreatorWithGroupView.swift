//
//  InvitationCreatorWithGroupView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct InvitationCreatorWithGroupView: View {
    @EnvironmentObject private var router: NavigationRouter
    @State var isCompleted: Bool = false

    var body: some View {
        ZStack {
            InvitationCreatorBackground()
                .padding(.top, 30)

            VStack() {
                TUKNavigationCancelBar(cancelActionType: .pop)
                    .padding(.trailing, 16)

                TUKTitleSectionView(title: "가볍게 제안하고\n만남을 이어가세요")
                    .padding(.leading, 20)
                
                if (isCompleted) {
                    CardContent()
                        .background(Color(.systemGray6))
                        .frame(width: 260, height: 370)
                        .cornerRadius(10)
                        .padding(.top, 60)
                } else {
                    EditingCardContent()
                        .background(Color(.systemGray6))
                        .frame(width: 260, height: 370)
                        .cornerRadius(10)
                        .padding(.top, 60)
                }

                Spacer()

                TUKButton(backgroundColor: Color("PrimaryColor"), cornerRadius: 15, action: {
                    if (isCompleted) {
                        router.popToRoot()
                    } else {
                        isCompleted = true
                    }
                }) {
                    Text(isCompleted ? "제안하기" : "다음")
                        .padding(.vertical, 16)
                        .foregroundColor(.white)
                        .font(.pretendard(.medium, size: 16))
                        .frame(maxWidth: .infinity)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
        }
    }
}

private struct EditingCardContent: View {
    @EnvironmentObject private var router: NavigationRouter

    @State private var items = ["제주도 여행가서", "새벽 4시까지", "전생 이야기 나누기"]
    @State private var editingIndex: Int? = nil

    var body: some View {
        VStack(spacing: 20) {
            Text("연락이 뜸해진 우리")
                .font(.notoSerifKR(.regular, size: 16))
                .foregroundColor(.gray)

            ForEach(items.indices, id: \.self) { index in
                if editingIndex == index {
                    TextField("직접 입력", text: $items[index])
                        .font(.notoSerifKR(.bold, size: 16))
                        .fixedSize(horizontal: true, vertical: false)
                        .padding(.horizontal, 31.5)
                        .padding(.vertical, 15)
                        .background(.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.5), lineWidth: 1)
                        )
                        .cornerRadius(10)
                } else {
                    ZStack(alignment: .topTrailing) {
                        HStack(spacing: 5) {
                            Button(action: {}) {
                                Image(systemName: "arrow.clockwise")
                                    .foregroundColor(.black)
                                    .frame(width: 20, height: 20)
                            }
                            Text(items[index])
                                .font(.notoSerifKR(.bold, size: 16))
                                .foregroundColor(.black)
                        }
                        .padding(.horizontal, 28.5)
                        .padding(.vertical, 15)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                        
                        Button(action: {
                            editingIndex = editingIndex == index ? nil : index
                        }) {
                            Image("ic_pencil_circle_fill")
                                .frame(width: 24, height: 24)
                        }
                        .offset(x: 8, y: -8)
                    }
                }
            }

            Text("어때")
                .font(.notoSerifKR(.regular, size: 16))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

private struct CardContent: View {
    var body: some View {
        VStack(spacing: 0) {
            HStack() {
                Spacer()
                Text("다음 만남은 계획대로\n되지 않아 친구들에게")
                    .font(.notoSerifKR(.regular, size: 14))
                    .multilineTextAlignment(.trailing)
                    .foregroundColor(.gray)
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
        }
        .padding([.vertical, .horizontal], 15)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    InvitationCreatorWithGroupView()
}
