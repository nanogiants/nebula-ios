//
//  Fonts+Extensions.swift
//  Nebula
//

import shared
import SwiftUI

enum Inter {
    case headline1
    case headline1Bold
    case headline2
    case headline2Bold
    case headline3
    case headline3Bold
    case bodyRegular
    case bodyBold
    case captionRegular
    case captionBold
    case explanatoryRegular
    case explanatoryBold

    var size: CGFloat {
        switch self {
        case .headline1, .headline1Bold:
            28
        case .headline2, .headline2Bold:
            22
        case .headline3, .headline3Bold:
            22
        case .bodyRegular, .bodyBold:
            17
        case .captionRegular, .captionBold:
            14
        case .explanatoryRegular, .explanatoryBold:
            12
        }
    }

    var font: ResourcesFontResource {
        switch self {
        case .headline1, .headline2:
            SharedRes.fonts().inter_medium
        case .headline1Bold, .headline2Bold, .headline3Bold, .bodyBold, .captionBold, .explanatoryBold:
            SharedRes.fonts().inter_bold
        case .headline3, .bodyRegular, .captionRegular, .explanatoryRegular:
            SharedRes.fonts().inter_regular
        }
    }
}

extension Font {
    static let headline1 = custom(.headline1)
    static let headline1Bold = custom(.headline1Bold)
    static let headline2 = custom(.headline2)
    static let headline2Bold = custom(.headline2Bold)
    static let headline3 = custom(.headline3)
    static let headline3Bold = custom(.headline3Bold)
    static let bodyRegular = custom(.bodyRegular)
    static let bodyBold = custom(.bodyBold)
    static let captionRegular = custom(.captionRegular)
    static let captionBold = custom(.captionBold)
    static let explanatoryRegular = custom(.explanatoryRegular)
    static let explanatoryBold = custom(.explanatoryBold)

    init(
        _ keypath: KeyPath<SharedRes.fonts, ResourcesFontResource>,
        withSize size: Double = 14.0
    ) {
        let res = SharedRes.fonts()[keyPath: keypath]
        let uiFont = FontProvider().getFont(resId: res, withSize: size)
        self.init(uiFont)
    }

    init(
        _ resource: ResourcesFontResource,
        withSize size: Double = 14.0
    ) {
        let uiFont = FontProvider().getFont(resId: resource, withSize: size)
        self.init(uiFont)
    }

    static func custom(
        _ type: Inter,
        size: CGFloat? = nil,
        weight: Font.Weight? = nil
    ) -> SwiftUI.Font {
        Self(type.font, withSize: size ?? type.size)
    }
}

extension View {
    func lineSpacing(for type: Inter) -> some View {
        self.lineSpacing(type.size / 3)
    }
}

#Preview {
    VStack {
        Text("Headline 1")
            .font(.headline1)

        Text("Headline 1 Bold")
            .font(.headline1Bold)

        Text("Headline 2")
            .font(.headline2)

        Text("Headline 2 Bold")
            .font(.headline2Bold)

        Text("Headline 3")
            .font(.headline3)

        Text("Headline 3 Bold")
            .font(.headline3Bold)

        Text("Body Regular")
            .font(.bodyRegular)

        Text("Body Bold")
            .font(.bodyBold)

        Text("Caption Regular")
            .font(.captionRegular)

        Text("Caption Bold")
            .font(.captionBold)

        Text("Explanatory Regular")
            .font(.explanatoryRegular)

        Text("Explanatory Bold")
            .font(.explanatoryBold)
    }
}
