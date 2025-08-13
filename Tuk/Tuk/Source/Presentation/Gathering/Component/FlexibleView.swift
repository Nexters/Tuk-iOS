//
//  FlexibleView.swift
//  Tuk
//
//  Created by 김수민 on 8/7/25.
//

import SwiftUI

struct FlexibleView<Data: Collection, Content: View>: View where Data.Element: Hashable {
    let data: Data
    let spacing: CGFloat
    let alignment: HorizontalAlignment
    let content: (Data.Element) -> Content

    @State private var sizes: [AnyHashable: CGSize] = [:]

    var body: some View {
        GeometryReader { geometry in
            self.generateContent(in: geometry)
        }
    }

    private func generateContent(in geometry: GeometryProxy) -> some View {
        var rows: [[Data.Element]] = []
        var currentRow: [Data.Element] = []
        var currentWidth: CGFloat = 0

        for element in data {
            let size = sizes[element] ?? CGSize(width: 100, height: 40)
            if currentWidth + size.width + spacing > geometry.size.width {
                rows.append(currentRow)
                currentRow = [element]
                currentWidth = size.width + spacing
            } else {
                currentRow.append(element)
                currentWidth += size.width + spacing
            }
        }

        if !currentRow.isEmpty {
            rows.append(currentRow)
        }

        return VStack(alignment: alignment, spacing: spacing) {
            ForEach(rows, id: \.self) { row in
                HStack(spacing: spacing) {
                    ForEach(row, id: \.self) { element in
                        content(element)
                            .fixedSize()
                            .background(
                                GeometryReader { geo in
                                    Color.clear.preference(
                                        key: SizePreferenceKey.self,
                                        value: [AnyHashable(element): geo.size]
                                    )
                                }
                            )
                    }
                    Spacer(minLength: 0)
                }
            }
        }
        .onPreferenceChange(SizePreferenceKey.self) { prefs in
            sizes.merge(prefs, uniquingKeysWith: { $1 })
        }
    }
}

private struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: [AnyHashable: CGSize] = [:]

    static func reduce(value: inout [AnyHashable: CGSize], nextValue: () -> [AnyHashable: CGSize]) {
        value.merge(nextValue(), uniquingKeysWith: { $1 })
    }
}
