//
//  InvitationSuccessView.swift
//  Tuk
//
//  Created by 김수민 on 8/14/25.
//

import SwiftUI

struct InvitationSuccessView: View {
    @State private var showShareSheet = false
    private let invitationId: Int
    private var meetURL: URL {
        URL(string: "https://www.tuk.kr/invite/meet/\(invitationId)")!
    }
    
    init(invitationId: Int) {
        self.invitationId = invitationId
    }

    var body: some View {
        ZStack(alignment: .top) {
            TUKNavigationCancelBar(cancelActionType: .popToRoot)
                .padding(.horizontal, 16)

            VStack(spacing: 0) {
                Spacer()
                VStack(spacing: 24) {
                    Text("초대장이 링크가\n생성되었어요")
                        .font(.notoSerifKR(.medium, size: 22))
                        .multilineTextAlignment(.center)
                    
                    Text("지금 바로 간편하게 공유해 보세요")
                        .font(.pretendard(.regular, size: 14))
                        .foregroundColor(.gray)
                }
                
                HStack(spacing: 15) {
                    Text(meetURL.absoluteString)
                        .font(.pretendard(.regular, size: 12))
                    
                    Button(action: {showShareSheet = true}) {
                        Text("공유하기")
                            .font(.pretendard(.regular, size: 12))
                            .underline()
                            .foregroundColor(.black)
                    }
                }
                .padding(.vertical, 21)
                .frame(maxWidth: .infinity)
                .background(Color(.systemGray6))
                .cornerRadius(15)
                .padding(.top, 30)
                .padding(.horizontal, 20)
                Spacer()
            }
        }
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(items: [meetURL])
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    InvitationSuccessView(invitationId: 1)
}
