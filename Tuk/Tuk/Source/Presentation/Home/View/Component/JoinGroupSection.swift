//
//  JoinGroupSection.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import SwiftUI

struct JoinGroupSection: View {
    @EnvironmentObject private var router: NavigationRouter
    @Binding var selectedGatheringIndex: Int?

    let gatherings: [Gathering]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(spacing: 24) {
                Button(action: {
                    router.push(.createGroupName)
                }) {
                    HStack(spacing: 4) {
                        Image(systemName: "plus")
                        Text("모임 생성")
                            .font(.pretendard(.regular, size: 14))
                    }
                    .foregroundColor(.black)
                }

                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(.white)

                ForEach(Array(gatherings.enumerated()), id: \.element.id) { index, gathering in
                    GatheringCell(gathering: gathering) {
                        selectedGatheringIndex = index
                        router.push(.groupDetail(gatheringId: gathering.id))
                    }
                }
            }
        }
        .padding(.vertical, 24)
        .padding(.horizontal, 20)
        .background(Color.white.opacity(0.34))
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.15), radius: 30, x: 0, y: 15)
    }
}

//#Preview {
//    JoinGroupSection()
//}
