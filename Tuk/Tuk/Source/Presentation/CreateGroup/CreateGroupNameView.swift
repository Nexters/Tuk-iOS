//
//  CreateGroupNameView.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct CreateGroupNameView: View {
    @State private var inputText: String = ""
    
    var body: some View {
        VStack() {
            NavigationBackButton()

            CreateGroupTitleSection(title: "어떤 모임을\n만들까요?", subtitle: "기존에 쓰던 모임명이 없다면\n센스를 발휘해 보세요.")
                .padding(.top, 10)
                .padding(.horizontal, 20)

            Spacer().frame(height: 48)

            VStack(alignment: .leading, spacing: 6) {
                Text("모임명")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                TextField(text: $inputText) {
                    Text("e.g. 오랜만에 한잔해")
                        .font(.system(size: 16))
                        .foregroundColor(.gray)
                }
            }
            .padding(20)
            .background(Color(.systemGray6))
            .cornerRadius(15)
            .padding(.horizontal, 20)

            Spacer()
            
            TUKButton(backgroundColor: .black, cornerRadius: 15, action: {
                
            }) {
                Text("다음")
                    .foregroundColor(.white)
                    .font(.system(size: 16))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical,16)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 32)
        }
    }
}

private struct GroupNameTextField: View {
    @Binding private var inputText: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("모임명")
                .font(.system(size: 12))
                .foregroundColor(.gray)

            TextField(text: $inputText) {
                Text("e.g. 오랜만에 한잔해")
                    .font(.system(size: 16))
                    .foregroundColor(.gray)
            }
        }
        .padding(20)
        .background(Color(.systemGray6))
        .cornerRadius(15)
    }
}

#Preview {
    CreateGroupNameView()
}
