//
//  GroupKeywordInputView.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct GroupKeywordInputView: View {
    @EnvironmentObject private var router: NavigationRouter

    var body: some View {
        VStack() {
            TUKNavigationCancelBar()
            
            TUKTitleSectionView(title: "마지막으로\n모임에 대해 알려주세요",
                                    subtitle: "만남을 가지면 주로 무엇을 하나요?")
            .padding(.top, 10)
            
            KeywordListView(title: "액티비티")
                .padding(.top, 30)
            KeywordListView(title: "집에서")
            KeywordListView(title: "여행/ 나들이")
            
            Spacer()
            
            HStack(spacing: 5) {
                TUKButton(strokeColor: Color(.systemGray3), cornerRadius: 15, action: {
                    router.pop()
                }) {
                    Text("이전")
                        .foregroundColor(.black)
                        .font(.pretendard(.medium, size: 16))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                }
                
                TUKButton(backgroundColor: Color("PrimaryColor"), cornerRadius: 15, action: {
                    router.popToRoot()
                }) {
                    Text("생성하기")
                        .foregroundColor(.white)
                        .font(.pretendard(.medium, size: 16))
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

    let options: [String] = ["밥 먹기", "드라이브", "호캉스", "당일치기 여행", "보드게임", "연애 이야기"]
    
    @State private var selectedIndex: Int? = nil

    init(title: String) {
        self.title = title
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.pretendard(.regular, size: 12))
                .foregroundColor(.gray)

            FlexibleView(data: options.indices, spacing: 7, alignment: .leading) { index in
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
                        Text(options[index])
                            .lineLimit(1)
                            .font(.pretendard(.regular, size: 14))
                            .frame(maxWidth: 120)
                            .foregroundColor(selectedIndex == index ? .white : .black)
                        
                        if selectedIndex == index {
                            Image(systemName: "xmark.circle.fill")
                                .frame(width: 16, height: 16)
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(selectedIndex == index ? Color.black : Color.clear)
                    .clipShape(RoundedRectangle(cornerRadius: 100))
                }
            }
        }
    }
}

private struct FlexibleView<Data: Collection, Content: View>: View where Data.Element: Hashable {
    let data: Data
    let spacing: CGFloat
    let alignment: HorizontalAlignment
    let content: (Data.Element) -> Content

    @State private var sizes: [AnyHashable: CGSize] = [:]

    var body: some View {
        GeometryReader { geometry in
            self.generateContent(in: geometry)
        }
    }

    private func generateContent(in geometry: GeometryProxy) -> some View {
        var rows: [[Data.Element]] = []
        var currentRow: [Data.Element] = []
        var currentWidth: CGFloat = 0

        for element in data {
            let size = sizes[element] ?? CGSize(width: 100, height: 40)

            if currentWidth + size.width + spacing > geometry.size.width {
                rows.append(currentRow)
                currentRow = [element]
                currentWidth = size.width + spacing
            } else {
                currentRow.append(element)
                currentWidth += size.width + spacing
            }
        }

        if !currentRow.isEmpty {
            rows.append(currentRow)
        }

        return VStack(alignment: alignment, spacing: spacing) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: spacing) {
                    ForEach(row, id: \.self) { element in
                        content(element)
                            .fixedSize()
                            .background(
                                GeometryReader { geo in
                                    Color.clear.preference(
                                        key: SizePreferenceKey.self,
                                        value: [AnyHashable(element): geo.size]
                                    )
                                }
                            )
                    }
                    Spacer(minLength: 0)
                }
            }
        }
        .onPreferenceChange(SizePreferenceKey.self) { prefs in
            sizes.merge(prefs, uniquingKeysWith: { $1 })
        }
    }
}

private struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: [AnyHashable: CGSize] = [:]

    static func reduce(value: inout [AnyHashable: CGSize], nextValue: () -> [AnyHashable: CGSize]) {
        value.merge(nextValue(), uniquingKeysWith: { $1 })
    }
}

#Preview {
    GroupKeywordInputView()
}
