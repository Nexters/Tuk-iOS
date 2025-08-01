//
//  Extension+Font.swift
//  Tuk
//
//  Created by 김수민 on 8/1/25.
//

import SwiftUI

extension Font {
    static func pretendard(_ weight: FontWeight, size: CGFloat) -> Font {
        let fontName: String
        switch weight {
        case .regular:
            fontName = "Pretendard-Regular"
        case .medium:
            fontName = "Pretendard-Medium"
        case .bold:
            fontName = "Pretendard-Bold"
        }

        return Font.custom(fontName, size: size)
    }

    enum FontWeight {
        case regular
        case medium
        case bold
    }
    
    static func notoSerifKR(_ weight: FontWeight, size: CGFloat) -> Font {
        let fontName: String
        switch weight {
        case .regular:
            fontName = "NotoSerifCJKkr-Regular"
        case .medium:
            fontName = "NotoSerifCJKkr-Medium"
        default:
            fontName = "NotoSerifCJKkr-Medium"
        }

        return Font.custom(fontName, size: size)
    }
}
