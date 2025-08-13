//
//  GatheringCell.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import SwiftUI

struct GatheringCell: View {
    let gathering: Gathering
    let action: () -> Void

    var body: some View {
        TUKArrowCell(action: action, iconSize: 24) {
            VStack(alignment: .leading, spacing: 2) {
                Text(gathering.name)
                    .font(.pretendard(.medium, size: 14))
                    .foregroundColor(.black)
                Text("마지막 연락 \(gathering.lastNotificationTime)")
                    .font(.pretendard(.medium, size: 12))
                    .foregroundColor(.gray)
            }
        }
    }
}
