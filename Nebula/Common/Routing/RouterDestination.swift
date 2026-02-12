//
//  AppCoordinator+Route.swift
//  Nebula
//

import SwiftUI
import shared

enum RouterDestination: Hashable, Equatable {
    case history
    case checkDetails(dbId: Int)
    case indicatorDetails(FakeNewsIndicator, CheckRequest)
    case articleDetails(Article)

    @ViewBuilder
    var view: some View {
        switch self {
        case .history:
            ChecksHistoryView()
        case let .checkDetails(dbId):
            ChecksDetailsView(id: dbId)
        case let .indicatorDetails(indicator, _):
            IndicatorDetailsView(indicator: indicator)
        case let .articleDetails(article):
            ArticleDetailView(article: article)
        }
    }
}
