//
//  MeetingFrequencyInputView.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct MeetingFrequencyInputView: View {
    var body: some View {
        VStack() {
            TUKNavigationCancelBar()
            
            TUKTitleSectionView(title: "앞으로 얼마나\n자주 만나면 좋을까요?", subtitle: "부담 없는 주기가 제일 오래가요")
                .padding(.top, 10)
            
            Spacer().frame(height: 48)
            
            FrequencyListView()
            
            Spacer()
            
            HStack(spacing: 5) {
                TUKButton(strokeColor: Color(.systemGray3), cornerRadius: 15, action: {
                    
                }) {
                    Text("이전")
                        .foregroundColor(.black)
                        .font(.system(size: 16))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,16)
                }
                
                TUKButton(backgroundColor: .black, cornerRadius: 15, action: {
                    
                }) {
                    Text("다음")
                        .foregroundColor(.white)
                        .font(.system(size: 16))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,16)
                }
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
        Option(title: "한달", subtitle: "매월 만남"),
        Option(title: "2개월", subtitle: "2개월 마다 만남"),
        Option(title: "3개월", subtitle: "분기별 만남"),
        Option(title: "6개월", subtitle: "6개월 마다 만남"),
    ]

    @State private var selectedIndex: Int? = nil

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
                    .font(.system(size: 14))
                    .foregroundColor(.black)
                
                Text(option.subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: isSelected ? "circle.inset.filled" : "circle")
                .foregroundColor(.black)
                .font(.system(size: 24))
        }
    }
}

#Preview {
    MeetingFrequencyInputView()
}
