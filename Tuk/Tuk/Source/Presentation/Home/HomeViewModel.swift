//
//  HomeViewModel.swift
//  Tuk
//
//  Created by 김수민 on 7/20/25.
//

import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var offsetY: CGFloat? = nil
    @Published var isModalUp: Bool = false

    func handleDragEnded(value: DragGesture.Value, geometry: GeometryProxy) {
        let hiddenPosition = (geometry.size.height / 8) * 7
        let shownPosition = geometry.size.height * 2 / 7
        let currentOffsetY = offsetY ?? hiddenPosition
        let finalOffset = currentOffsetY + value.translation.height

        let midPoint = (shownPosition + hiddenPosition) * 3 / 4
        let downPoint = (shownPosition + hiddenPosition) / 4

        offsetY = finalOffset

        withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
            if finalOffset < midPoint && value.translation.height < 0 {
                offsetY = shownPosition
                isModalUp = true
            } else if finalOffset > downPoint && value.translation.height > 0 {
                offsetY = hiddenPosition
                isModalUp = false
            }
        }
    }

    func currentOffset(geometry: GeometryProxy, dragOffset: CGFloat) -> CGFloat {
        let hiddenPosition = (geometry.size.height / 8) * 7
        return (offsetY ?? hiddenPosition) + dragOffset
    }
}
