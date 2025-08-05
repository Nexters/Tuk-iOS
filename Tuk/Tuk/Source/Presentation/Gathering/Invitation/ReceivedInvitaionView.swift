//
//  ReceivedInvitaionView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct ReceivedInvitaionView: View {
    @State var isEmpty: Bool = false

    var body: some View {
        VStack() {
            TUKNavigationBackBar(title: "받은 초대장")
            Spacer()
        }
    }
}

#Preview {
    ReceivedInvitaionView()
}
