//
//  InvitaionManagerView.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

import SwiftUI

struct InvitationManagerView: View {
    @State private var selectedIndex: Int = 0
    private let tabs = ["보낸 초대장", "받은 초대장"]

    var body: some View {
        VStack(spacing: 0) {
            TUKNavigationBackBar(title: "받은 초대장")

            TUKTabBar(tabs: tabs, selectedIndex: $selectedIndex)
                .padding(.top, 19)

            Spacer()
        }
    }
}

#Preview {
    InvitationManagerView()
}
