//
//  PresentationDestination.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 13.05.24.
//

import shared
import SwiftUI

enum PresentationDestination: Hashable {
    case example

    @ViewBuilder
    var view: some View {
        switch self {
        case .example:
            EmptyView()
        }
    }
}

// MARK: Identifiable

extension PresentationDestination: Identifiable {
    var id: Self {
        self
    }
}
