//
//  NavigationBackButton.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct NavigationBackButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        HStack {
            Spacer()
            Button(action: {
                dismiss()
            }) {
                Image("ic_cancel")
                    .resizable()
                    .frame(width: 32, height: 32)
            }
            .padding(.vertical, 16)
            .padding(.trailing, 20)
        }
    }
}

#Preview {
    NavigationBackButton()
}
