//
//  InvitationLinkView.swift
//  Tuk
//
//  Created by 김수민 on 8/2/25.
//

import SwiftUI

struct InvitationLinkView: View {
    @ObservedObject var invitationViewModel: InvitationViewModel

    init() {
        let container = AppDIContainer.shared
        self._invitationViewModel = ObservedObject(wrappedValue: container.resolve())
    }

    var body: some View {
        VStack(spacing: 0) {
            TUKNavigationBackBar(title: "모임 초대 링크")
            
            VStack(alignment: .leading) {
                Text("초대 링크를 통해 누군가 모임에 참여할 수 있요")
                    .font(.pretendard(.regular, size: 14))
                    .foregroundColor(.gray)
                LinkContentView(gatheringId: invitationViewModel.gatherings[invitationViewModel.selectedGatheringIndex ?? 0].id)
                    .padding(.top, 15)
            }
            .padding(.top, 20)
            .padding(.horizontal, 20)
            
            Spacer()
        }
        
    }
}

private struct LinkContentView: View {
    let gatheringId: Int
    
    var body: some View {
        VStack(spacing: 15) {
            Text("https://www.tuk.kr/invite/gathering/\(gatheringId)")
                .font(.pretendard(.regular, size: 12))
                .frame(maxWidth: .infinity)

            HStack() {
                TUKButton(strokeColor: .black, backgroundColor: .white, cornerRadius: 100, action: {}) {
                    Text("복사하기")
                        .font(.pretendard(.medium, size: 14))
                        .foregroundColor(.black)
                        .padding(.horizontal, 24.5)
                        .padding(.vertical, 7)
                }
                
                TUKButton(strokeColor: .black, backgroundColor: .white, cornerRadius: 100, action: {}) {
                    Text("공유하기")
                        .font(.pretendard(.medium, size: 14))
                        .foregroundColor(.black)
                        .padding(.horizontal, 24.5)
                        .padding(.vertical, 7)
                }
            }
        }
        .padding(.vertical, 34)
        .background(Color(.systemGray6))
        .cornerRadius(20)
    }
}

#Preview {
    InvitationLinkView()
}
