//
//  CreateGroupNameView.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct CreateGroupNameView: View {
    @EnvironmentObject private var router: NavigationRouter
    @ObservedObject var viewModel: GroupKeywordInputViewModel
    @State private var lastPathCount: Int = 0

    init() {
        let container = AppDIContainer.shared
        self._viewModel = ObservedObject(wrappedValue: container.resolve())
    }

    var body: some View {
        VStack() {
            TUKNavigationCancelBar(cancelActionType: .popToRoot)
            
            TUKTitleSectionView(title: "어떤 모임을\n만들까요?", subtitle: "기존에 쓰던 모임명이 없다면\n센스를 발휘해 보세요.")
                .padding(.top, 10)
            
            Spacer().frame(height: 48)
            
            VStack(alignment: .leading, spacing: 6) {
                Text("모임명")
                    .font(.pretendard(.medium, size: 12))
                    .foregroundColor(.gray)
                TextField("e.g. 오랜만에 한잔해", text: $viewModel.gathering.gatheringName)
                    .font(.pretendard(.regular, size: 16))
                    .foregroundColor(.black)
            }
            .padding(20)
            .background(Color(.systemGray6))
            .cornerRadius(15)
            
            Spacer()
            
            let isInputEmpty = viewModel.gathering.gatheringName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            let buttonColor = isInputEmpty ? Color(.systemGray4) : Color("PrimaryColor")
            
            TUKButton(
                backgroundColor: buttonColor,
                cornerRadius: 15,
                action: {
                    router.push(.meetingFrequencyInput(mode: .create))
                }
            ) {
                Text("다음")
                    .font(.pretendard(.bold, size: 16))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
            }
            .disabled(isInputEmpty)
            .padding(.bottom, 32)
        }
        .padding(.horizontal, 20)
        .onAppear {
            lastPathCount = router.path.count
        }
        .onDisappear(perform: {
            if router.path.count < lastPathCount {
                viewModel.gathering.gatheringName = ""
            }
        })
    }
}

#Preview {
    CreateGroupNameView()
}
