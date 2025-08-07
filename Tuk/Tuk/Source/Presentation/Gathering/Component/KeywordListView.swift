//
//  KeywordListView.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import SwiftUI

struct KeywordListView: View {
    let title: String
    let options: [TagDTO]
    @Binding var selectedTagIds: Set<Int>

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.pretendard(.regular, size: 12))
                .foregroundColor(.gray)

            FlexibleView(data: options, spacing: 7, alignment: .leading) { tag in
                // 반드시 아래처럼!
                TUKButton(
                    strokeColor: Color(.systemGray3),
                    cornerRadius: 100,
                    action: {
                        withAnimation(nil) {
                            if selectedTagIds.contains(tag.id) {
                                selectedTagIds.remove(tag.id)
                            } else {
                                selectedTagIds.insert(tag.id)
                            }
                        }
                    }
                ) {
                    HStack(spacing: 4) {
                        Text(tag.name)
                            .lineLimit(1)
                            .font(.pretendard(.regular, size: 14))
                            .frame(maxWidth: 120)
                            .foregroundColor(selectedTagIds.contains(tag.id) ? .white : .black)
                        if selectedTagIds.contains(tag.id) {
                            Image(systemName: "xmark.circle.fill")
                                .frame(width: 16, height: 16)
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(selectedTagIds.contains(tag.id) ? Color.black : Color.clear)
                    .clipShape(RoundedRectangle(cornerRadius: 100))
                }
            }

        }
    }
}
