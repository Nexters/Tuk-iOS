//
//  NameSettingView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

enum NameSettingMode {
    case onBoarding
    case edit
}

struct NameSettingView: View {
    @EnvironmentObject var router: NavigationRouter
    @EnvironmentObject var session: SessionManager
    @ObservedObject var viewModel: NameSettingViewModel
    
    public let mode: NameSettingMode

    init(mode: NameSettingMode) {
        self.mode = mode
        let container = AppDIContainer.shared
        self._viewModel = ObservedObject(wrappedValue: container.resolve())
    }

    var body: some View {
        VStack() {
            if (mode == .edit) {
                TUKNavigationBackBar(title: "이름 설정")
            } else {
                Spacer()
                    .frame(height: 64)
            }

            VStack() {
                TUKTitleSectionView(title: "어떤 이름으로 친구들에게\n인사할까요?", subtitle: "모임 안에서 나를 알아볼 수 있게,\n설명을 적어주세요.")
                
                Spacer().frame(height: 48)
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("이름")
                        .font(.pretendard(.medium, size: 12))
                        .foregroundColor(.gray)
                    TextField("이름을 입력해주세요.", text: $viewModel.inputText)
                        .font(.pretendard(.regular, size: 16))
                        .foregroundColor(.black)
                        .onAppear {
                            viewModel.inputText = viewModel.currentName
                        }
                }
                .padding(20)
                .background(Color(.systemGray6))
                .cornerRadius(15)
                
                Spacer()
                
                let isInputEmpty = viewModel.inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                let buttonColor = isInputEmpty ? Color(.systemGray4) : Color("PrimaryColor")
                
                TUKButton(
                    backgroundColor: buttonColor,
                    cornerRadius: 15,
                    action: {
                        viewModel.updateName()
                        if (mode == .edit) {
                            router.pop()
                        } else {
                            session.startSession()
                            router.popToRoot()
                        }
                    }
                ) {
                    Text("저장하기")
                        .font(.pretendard(.medium, size: 16))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                }
                .disabled(isInputEmpty)
                .padding(.bottom, 32)
            }
            .padding(.horizontal, 20)
        }
        .onAppear(perform: {
            viewModel.viewAppear()
        })
    }
}

#Preview {
    NameSettingView(mode: .edit)
}
