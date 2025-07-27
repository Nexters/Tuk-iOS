//
//  GroupKeywordInputView.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct GroupKeywordInputView: View {
    var body: some View {
        VStack() {
            NavigationBackButton()
            
            CreateGroupTitleSection(title: "마지막으로\n모임에 대해 알려주세요",
                                    subtitle: "만남을 가지면 주로 무엇을 하나요?")
            .padding(.top, 10)
            
            KeywordListView(title: "액티비티")
                .padding(.top, 30)
            KeywordListView(title: "집에서")
                .padding(.top, 30)
            KeywordListView(title: "여행/ 나들이")
                .padding(.top, 30)
            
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
                    Text("생성하기")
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

private struct KeywordListView: View {
    private let title: String
    public var hasAddButton: Bool = false
    let options: [String] = ["밥 먹기", "드라이브", "호캉스"]
    //    let options: [String] = ["가나다", "TAG", "TAG", "ABCDE", "가나다라마바사아자차카"]
    
    @State private var selectedIndex: Int? = nil

    init(title: String, hasAddButton: Bool = false) {
        self.title = title
        self.hasAddButton = hasAddButton
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.gray)

            HStack(spacing: 7) {
                ForEach(options.indices, id: \.self) { index in
                    TUKButton(
                        strokeColor: Color(.systemGray3),
                        cornerRadius: 100,
                        action: {
                            withAnimation(nil) {
                                if selectedIndex == index {
                                    selectedIndex = nil
                                } else {
                                    selectedIndex = index
                                }
                            }
                        }
                    ) {
                        HStack(spacing: 4) {
                            Text("\(options[index])")
                                .lineLimit(1)
                                .font(.system(size: 14))
                                .frame(maxWidth: 120)
                                .fixedSize(horizontal: true, vertical: true)
                                .foregroundColor(selectedIndex == index ? .white : .black)
                                .clipShape(RoundedRectangle(cornerRadius: 100))
                            
                            if (selectedIndex == index) {
                                Image(systemName: "xmark.circle.fill")
                                    .frame(width: 16, height: 16)
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(
                            selectedIndex == index ? .black : .clear
                        )
                    }
                }
                
                if hasAddButton {
                    TUKButton(strokeColor: Color(.systemGray3), cornerRadius: 100, action: {}) {
                        Image(systemName: "plus")
                            .resizable()
                            .frame(width: 14, height: 14)
                            .foregroundColor(.black)
                            .padding(10)
                    }
                }
                
                Spacer()
            }
            .padding(.bottom, 10)
            
            HStack(spacing: 7) {
                ForEach(options.indices, id: \.self) { index in
                    TUKButton(
                        strokeColor: Color(.systemGray3),
                        cornerRadius: 100,
                        action: {
                            withAnimation(nil) {
                                if selectedIndex == index {
                                    selectedIndex = nil
                                } else {
                                    selectedIndex = index
                                }
                            }
                        }
                    ) {
                        HStack(spacing: 4) {
                            Text("\(options[index])")
                                .lineLimit(1)
                                .font(.system(size: 14))
                                .frame(maxWidth: 120)
                                .fixedSize(horizontal: true, vertical: true)
                                .foregroundColor(selectedIndex == index ? .white : .black)
                                .clipShape(RoundedRectangle(cornerRadius: 100))
                            
                            if (selectedIndex == index) {
                                Image(systemName: "xmark.circle.fill")
                                    .frame(width: 16, height: 16)
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(
                            selectedIndex == index ? .black : .clear
                        )
                    }
                }
                
                if hasAddButton {
                    TUKButton(strokeColor: Color(.systemGray3), cornerRadius: 100, action: {}) {
                        Image(systemName: "plus")
                            .resizable()
                            .frame(width: 14, height: 14)
                            .foregroundColor(.black)
                            .padding(10)
                    }
                }
                
                Spacer()
            }
        }
    }
}


#Preview {
    GroupKeywordInputView()
}
