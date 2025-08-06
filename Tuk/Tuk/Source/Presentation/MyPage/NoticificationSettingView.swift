//
//  NoticificationView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct NotificationSettingView: View {
    @State var isOn: Bool = false

    var body: some View {
        VStack() {
            TUKNavigationBackBar(title: "알림 설정")

            VStack(alignment: .leading) {
                if (isOn) {
                    TUKTitleSectionView(title: "기기 알림이\n켜져있어요.", subtitle: "친구들의 만남 제안을 놓치지 않도록\n알림을 보내드릴게요.")
                } else {
                    TUKTitleSectionView(title: "기기 알림이\n꺼져있어요.", subtitle: "친구들의 만남 제안을 놓치지 않기 위해\n알림 허용이 필요해요")
                    TUKPrimaryButton(text: "기기 알림 켜기", action: {
                        if let appSettings = URL(string: UIApplication.openSettingsURLString) {
                           UIApplication.shared.open(appSettings)
                       }
                    })
                    .padding(.top, 48)
                }
                
                Spacer()
            }
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    NotificationSettingView()
}
