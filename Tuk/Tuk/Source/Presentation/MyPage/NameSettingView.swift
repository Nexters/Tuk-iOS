//
//  NameSettingView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct NameSettingView: View {
    @EnvironmentObject var router: NavigationRouter
    @State private var inputText: String = ""
    @State private var isNextActive: Bool = false
    
    var body: some View {
        VStack() {
            TUKNavigationBackBar(title: "이름 설정")
            VStack() {
                TUKTitleSectionView(title: "어떤 이름으로 친구들에게\n인사할까요?", subtitle: "모임 안에서 나를 알아볼 수 있게,\n설명을 적어주세요.")
                
                Spacer().frame(height: 48)
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("이름")
                        .font(.pretendard(.medium, size: 12))
                        .foregroundColor(.gray)
                    TextField("이름을 입력해주세요.", text: $inputText)
                        .font(.pretendard(.regular, size: 16))
                        .foregroundColor(.black)
                }
                .padding(20)
                .background(Color(.systemGray6))
                .cornerRadius(15)
                
                Spacer()
                
                let isInputEmpty = inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                let buttonColor = isInputEmpty ? Color(.systemGray4) : Color("PrimaryColor")
                
                TUKButton(
                    backgroundColor: buttonColor,
                    cornerRadius: 15,
                    action: {
                        router.pop()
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
    }
}

#Preview {
    NameSettingView()
}
