//
//  InvitationLinkView.swift
//  Tuk
//
//  Created by 김수민 on 8/2/25.
//

import SwiftUI

struct InvitationLinkView: View {
    @ObservedObject var invitationViewModel: InvitationViewModel
    @State private var showCopiedToast = false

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
                LinkContentView(showCopiedToast: $showCopiedToast, gatheringId: invitationViewModel.gatherings[invitationViewModel.selectedGatheringIndex ?? 0].id)
                    .padding(.top, 15)
            }
            .padding(.top, 20)
            .padding(.horizontal, 20)
            
            Spacer()
        }
        .overlay(alignment: .bottom) {
            Group {
                if showCopiedToast {
                    HStack(spacing: 8) {
                        Image(systemName: "checkmark.circle.fill")
                            .imageScale(.large)
                            .foregroundColor(.white)
                        Text("링크가 복사되었어요")
                            .font(.pretendard(.medium, size: 13))
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(.black.opacity(0.85))
                    .clipShape(Capsule())
                    .shadow(radius: 6)
                    .padding(.bottom, 12)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
        .animation(.easeInOut(duration: 0.25), value: showCopiedToast)
    }
}

private struct LinkContentView: View {
    @State private var showShare: Bool = false
    @Binding var showCopiedToast: Bool

    public let gatheringId: Int
    private var inviteURL: URL {
        URL(string: "https://www.tuk.kr/invite/gathering/\(gatheringId)")!
    }
    
    var body: some View {
        VStack(spacing: 15) {
            Text(inviteURL.absoluteString)
                .font(.pretendard(.regular, size: 12))
                .frame(maxWidth: .infinity)

            HStack() {
                TUKButton(strokeColor: .black, backgroundColor: .white, cornerRadius: 100, action: {copyLink()}) {
                    Text("복사하기")
                        .font(.pretendard(.medium, size: 14))
                        .foregroundColor(.black)
                        .padding(.horizontal, 24.5)
                        .padding(.vertical, 7)
                }
                
                TUKButton(strokeColor: .black, backgroundColor: .white, cornerRadius: 100, action: {showShare = true}) {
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
        .sheet(isPresented: $showShare) {
            ShareSheet(items: [inviteURL.absoluteString])
                .presentationDetents([.medium, .large])
        }
    }
    
    private func copyLink() {
        UIPasteboard.general.string = inviteURL.absoluteString
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        showCopiedToast = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            showCopiedToast = false
        }
    }
}

#Preview {
    InvitationLinkView()
}
