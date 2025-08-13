//
//  CreateGroupSection.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import SwiftUI

struct CreateGroupSection: View {
    @EnvironmentObject var router: NavigationRouter
    @EnvironmentObject var session: SessionManager
    
    var body: some View {
        VStack(spacing: 20) {
            Text("모임을 생성하고\n넌지시 만남을 제안해보세요.")
                .font(.pretendard(.regular, size: 14))
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
            
            Button(action: {
                if (session.isLoggedIn) {
                    router.push(.createGroupName)
                } else {
                    router.push(.login)
                }
            }) {
                HStack(spacing: 4) {
                    Text("모임 생성하기")
                        .font(.pretendard(.medium, size: 13))
                        .foregroundColor(.white)
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(.white)
                        .frame(width: 16, height: 16)
                }
                .padding(.vertical, 8)
                .padding(.horizontal, 10)
                .background(
                    RoundedRectangle(cornerRadius: 100)
                        .fill(Color("PrimaryColor"))
                )
            }
        }
    }
}

#Preview {
    CreateGroupSection()
}
