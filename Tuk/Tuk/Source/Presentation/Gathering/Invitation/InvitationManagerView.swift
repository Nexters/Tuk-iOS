//
//  InvitaionManagerView.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

import SwiftUI

struct InvitationManagerView: View {
    @State var selectedIndex: Int
    private let tabs = ["보낸 초대장", "받은 초대장"]

    var body: some View {
        VStack(spacing: 0) {
            TUKNavigationBackBar(title: "초대장 보관함")
            
            TUKTabBar(tabs: tabs, selectedIndex: $selectedIndex)
                .padding(.top, 19)
                .padding(.horizontal, 20)

            if selectedIndex == 0 {
                ScrollView() {
                    VStack(spacing: 40) {
                            CardContent()
                                .frame(width: 260, height: 360)
                            CardContent()
                                .frame(width: 260, height: 360)
                            CardContent()
                                .frame(width: 260, height: 360)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                }
                .padding(.top, 30)
            } else {
                ReceiveInvitaionContents()
                .padding(.top, 30)
            }
        }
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
            .padding(.horizontal, 23)
        }
        .padding([.vertical, .horizontal], 15)
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}

struct ReceiveInvitaionContents: View {
    var body: some View {
        ScrollView() {
            VStack(spacing: 90) {
                ZStack() {
                    CardContent()
                        .frame(width: 260, height: 360)
                    Image("glass_invitation_card_purple")
                        .resizable()
                        .frame(width: 360, height: 365)
                        .offset(y: 50)
                }
                
                ZStack() {
                    Image("glass_invitation_card_orange")
                        .resizable()
                        .frame(width: 360, height: 365)
                        .offset(y: 50)
                    CardContent()
                        .frame(width: 260, height: 360)
                }
                
                ZStack() {
                    Image("glass_invitation_card_black")
                        .resizable()
                        .frame(width: 360, height: 365)
                        .offset(y: 50)
                    CardContent()
                        .frame(width: 260, height: 360)
                        
                }

                Spacer()
            }
            .frame(maxWidth: .infinity, alignment: .center)
        }
    }
}

#Preview {
    InvitationManagerView(selectedIndex: 1)
}
