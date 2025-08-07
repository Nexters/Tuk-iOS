//
//  HomeBackground.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import SwiftUI

struct HomeBackground: View {
    var body: some View {
        GeometryReader { geometry in
            Image("default_home_background")
                .resizable()
                .scaledToFill()
                .frame(width: geometry.size.width * 2, height: geometry.size.height * 1.2)
                .offset(x: -geometry.size.width * 0.55)
                .ignoresSafeArea()
        }
    }
}

#Preview {
    HomeBackground()
}
