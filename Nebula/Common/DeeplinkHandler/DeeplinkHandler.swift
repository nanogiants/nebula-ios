//
//  DeeplinkHandler.swift
//  Nebula
//
//  Created by Yasin Makin on 27.02.24.
//

import Foundation

protocol DeeplinkHandlerProtocol {
    func push(_ url: URL, router: some PushRouterRepresentable)
}

class DeeplinkHandler: DeeplinkHandlerProtocol {
    func push(_ url: URL, router: some PushRouterRepresentable) {
        guard let deeplinkPath = DeeplinkPath(url: url) else {
            return
        }

        switch deeplinkPath {
        case .offlineArticleAppFunctionality:
            router.push(.articleDetails(.appFunctionality))

        case .offlineArticlePartners:
            router.push(.articleDetails(.partners))
        }
    }
}
