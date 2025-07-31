//
//  TUKNavigationBackBar.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import SwiftUI

struct TUKNavigationBackBar: View {
    @Environment(\.dismiss) private var dismiss
    public let title: String?

    var body: some View {
        HStack (spacing: 5) {
            Button(action: {
                dismiss()
            }) {
                Image("ic_arrow_backward")
                    .resizable()
                    .frame(width: 32, height: 32)
            }
            .padding(.vertical, 16)
            .padding(.leading, 20)
            
            if let title = title {
                Text(title)
                    .font(.system(size: 18))
            }

            Spacer()
        }
    }
}

#Preview {
    TUKNavigationBackBar(title: "받은 초대장")
}
