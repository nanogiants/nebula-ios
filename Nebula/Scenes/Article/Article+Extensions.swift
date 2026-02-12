//
//  Article+Extensions.swift
//  Nebula
//
//  Created by Maria Wilfling on 21.03.25.
//

import SwiftUI
import shared

enum ArticleItem: Equatable, Hashable {
    case header(String)
    case paragraph(String)
    case image(ArticleImage)
    case infoBox(ArticleInfoBox)
}

struct ArticleImage: Equatable, Hashable {
    let resource: ResourcesImageResource
    let headline: String?
    let contentDescription: String

    init(_ resource: ResourcesImageResource, headline: String? = nil, contentDescription: String = "") {
        self.resource = resource
        self.headline = headline
        self.contentDescription = contentDescription
    }
}

struct ArticleInfoBox: Equatable, Hashable {
    let title: String?
    let text: String
    let resource: ResourcesImageResource
    let contentDescription: String = ""
}
