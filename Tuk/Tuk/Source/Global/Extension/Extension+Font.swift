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
            fontName = "pretendard_regular"
        case .medium:
            fontName = "pretendard_medium"
        case .bold:
            fontName = "pretendard_bold"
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
            fontName = "noto_serif_kr_regular"
        case .medium:
            fontName = "noto_serif_kr_medium"
        default:
            fontName = "noto_serif_kr_medium"
        }

        return Font.custom(fontName, size: size)
    }
}
