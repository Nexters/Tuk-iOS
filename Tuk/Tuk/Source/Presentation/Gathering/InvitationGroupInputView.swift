//
//  InvitationGroupInputView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct InvitationGroupInputView: View {
    @State var selectedIndex: Int? = nil

    var body: some View {
        VStack() {
            TUKNavigationCancelBar()
            
            TUKTitleSectionView(title: "어떤 모임에게\n넌지시 제안할까요?", subtitle: "가장 오랫동안 만나지 못한\n모임을 선택해보세요.")
                .padding(.top, 10)
            
            Spacer().frame(height: 48)
            
            FrequencyListView(selectedIndex: $selectedIndex)
            
            Spacer()
            
            HStack(spacing: 5) {
                TUKButton(strokeColor: Color(.systemGray3), cornerRadius: 15, action: {}) {
                    Text("이전")
                        .foregroundColor(.black)
                        .font(.pretendard(.medium, size: 16))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,16)
                }
                
                let isNotClicked = selectedIndex == nil
                let buttonColor = isNotClicked ? Color(.systemGray4) : Color("PrimaryColor")

                TUKButton(backgroundColor: buttonColor, cornerRadius: 15, action: {}) {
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
            
            SkipButton()
                .padding(.bottom, 16)
        }
        .padding(.horizontal, 20)
    }
}

private struct Option {
    let title: String
    let subtitle: String
}

private struct FrequencyListView: View {
    let options: [Option] = [
        Option(title: "가족같은 모임", subtitle: "마지막 알림 3달전"),
        Option(title: "다음 만남은 계획대로 되지 않아", subtitle: "마지막 알림 한달 전"),
        Option(title: "{모임명 최대 1줄 노출 초과 시 말줄임 표시 필요", subtitle: "마지막 알림 일주일 전")
    ]

    @Binding var selectedIndex: Int?

    var body: some View {
        VStack(spacing: 15) {
            ForEach(options.indices, id: \.self) { index in
                Button {
                    selectedIndex = index
                    print("선택된 인덱스: \(index)")
                } label: {
                    FrequencyListCell(option: options[index], isSelected: selectedIndex == index)
                }
                if index != options.indices.last {
                    Divider()
                }
            }
        }
    }
}

private struct FrequencyListCell: View {
    let option: Option
    let isSelected: Bool

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(option.title)
                    .font(.pretendard(.medium, size: 14))
                    .foregroundColor(.black)
                
                Text(option.subtitle)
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
