//
//  TUKTabBar.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import SwiftUI

struct TUKTabBar: View {
    let tabs: [String]
    @Binding var selectedIndex: Int

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                ForEach(tabs.indices, id: \.self) { index in
                    Button(action: {
                        selectedIndex = index
                    }) {
                        VStack(spacing: 12) {
                            Text(tabs[index])
                                .foregroundColor(selectedIndex == index ? .black : .gray)

                            Rectangle()
                                .frame(height: 2)
                                .foregroundColor(selectedIndex == index ? .black : .clear)
                        }
                        .frame(maxWidth: .infinity)
                    }
                }
            }
            .padding(.top, 19)

            Divider()
        }
    }
}

#Preview {
    @Previewable @State var selectedIndex: Int = 0
    TUKTabBar(tabs: ["보낸 초대장", "받은 초대장"],
              selectedIndex: $selectedIndex)
}
