//
//  CardStackView.swift
//  Tuk
//
//  Created by 김수민 on 8/1/25.
//

import SwiftUI

struct CardStackView: View {
    var body: some View {
        ZStack() {
            CardContent()
                .frame(width: 260, height: 360)
                .offset(y: -60)
            Image("glass_invitation_card")
                .resizable()
                .frame(width: 340, height: 365)
        }
    }
}

private struct CardContent: View {
    var body: some View {
        VStack() {
            Image("invitation_card_component1")
                .resizable()
                .frame(width: 18, height: 15)
                .padding(.top, 25)
            Spacer()
            HStack() {
                Text("연락이")
                Spacer()
                Text("뜸해진 우리")
            }
            .font(.notoSerifKR(.regular, size: 12))
            .foregroundColor(.gray)
            .padding(.horizontal, 23)
            .padding(.bottom, 13)
        }
        .background(Color("CardBackgroundColor"))
        .border(Color.black.opacity(0.05), width: 1)
        .cornerRadius(10)
    }
}

#Preview {
    CardStackView()
}
