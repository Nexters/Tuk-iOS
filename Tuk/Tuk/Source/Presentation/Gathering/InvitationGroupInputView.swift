//
//  InvitationGroupInputView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct InvitationGroupInputView: View {
    @EnvironmentObject private var router: NavigationRouter
    @ObservedObject var invitationViewModel: InvitationViewModel

    init() {
        let container = AppDIContainer.shared
        self._invitationViewModel = ObservedObject(wrappedValue: container.resolve())
    }

    var body: some View {
        VStack() {
            TUKNavigationCancelBar(
                cancelActionType: .pop,
                onPopToRoot: {
                    invitationViewModel.selectedGatheringIndex = nil
                }
            )
            
            TUKTitleSectionView(title: "어떤 모임에게\n넌지시 제안할까요?", subtitle: "가장 오랫동안 만나지 못한\n모임을 선택해보세요.")
                .padding(.top, 10)
            
            Spacer().frame(height: 48)
            
            FrequencyListView(
                gatherings: invitationViewModel.gatherings,
                selectedIndex: $invitationViewModel.selectedGatheringIndex
            )
            
            Spacer()
            
            HStack(spacing: 5) {
                let isNotClicked = invitationViewModel.selectedGatheringIndex == nil
                let buttonColor = isNotClicked ? Color(.systemGray4) : Color("PrimaryColor")

                TUKButton(backgroundColor: buttonColor, cornerRadius: 15, action: {
                    invitationViewModel.hasGroup = true
                    router.pop()
                }) {
                    Text("다음")
                        .foregroundColor(.white)
                        .font(.pretendard(.bold, size: 16))
                        .font(.system(size: 16))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,16)
                }
                .disabled(isNotClicked)
            }
            .padding(.bottom, 16)
        }
        .padding(.horizontal, 20)
    }
}

private struct FrequencyListView: View {
    let gatherings: [Gathering]

    @Binding var selectedIndex: Int?

    var body: some View {
        VStack(spacing: 15) {
            ForEach(gatherings.indices, id: \.self) { index in
                Button {
                    selectedIndex = index
                } label: {
                    FrequencyListCell(
                        gathering: gatherings[index],
                        isSelected: selectedIndex == index
                    )
                }
                if index != gatherings.indices.last {
                    Divider()
                }
            }
        }
    }
}

private struct FrequencyListCell: View {
    let gathering: Gathering
    let isSelected: Bool

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(gathering.name)
                    .font(.pretendard(.medium, size: 14))
                    .foregroundColor(.black)
                
                Text(gathering.lastNotificationTime)
                    .font(.pretendard(.regular, size: 14))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: isSelected ? "circle.inset.filled" : "circle")
                .foregroundColor(.gray)
                .font(.system(size: 24))
        }
    }
}


#Preview {
    InvitationGroupInputView()
}
