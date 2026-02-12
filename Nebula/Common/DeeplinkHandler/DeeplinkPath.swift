//
//  DeeplinkPath.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 05.03.24.
//

import Foundation
import shared

enum DeeplinkPath: String, CaseIterable {
    case offlineArticleAppFunctionality
    case offlineArticlePartners

    var url: URL? {
        let schemeLocal = "nebula"
        let hostLocal = "app"
        let localPrefix = "\(schemeLocal)://\(hostLocal)/"
        return URL(string: "\(localPrefix)\(self)")
    }

    init?(url: URL) {
        if let path = Self.allCases.first(where: { $0.url == url }) {
            self = path
            return
        }

        return nil
    }
}

extension URL {
    var isDeeplink: Bool {
        if DeeplinkPath(url: self) != nil {
            return true
        }
        return false
    }
}
