//
//  AttributedString+Extensions.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 31.10.24.
//

import shared
import SwiftUI

extension AttributedString {
    init(
        text: String,
        clickablePart: String,
        url: URL,
        foregroundColor: Color = Color(\.textFillColorBrand),
        underlined: Bool = true
    ) {
        var attributedString = AttributedString(text)
        guard let range = attributedString.range(of: clickablePart) else {
            self = attributedString
            return
        }

        attributedString[range].link = url
        attributedString[range].underlineStyle = underlined ? .single : nil
        attributedString[range].foregroundColor = foregroundColor
        self = attributedString
    }
}
