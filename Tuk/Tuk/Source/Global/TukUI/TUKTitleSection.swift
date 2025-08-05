//
//  CreateGroupTitleSection.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct TUKTitleSectionView: View {
    let title: String
    let subtitle: String?
    
    init (title: String, subtitle: String? = nil) {
        self.title = title
        self.subtitle = subtitle
    }

    var body: some View {
        VStack(spacing: 24) {
            Text(title)
                .font(.notoSerifKR(.medium, size: 22))
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity,  alignment: .leading)
            
            if let subtitle = subtitle {
                Text(subtitle)
                    .font(.pretendard(.regular, size: 14))
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity,  alignment: .leading)
            }
        }
    }
}

#Preview {
    TUKTitleSectionView(title: "어떤 모임을\n만들까요?", subtitle: "기존에 쓰던 모임명이 없다면\n센스를 발휘해 보세요.")
}
