//
//  MainView+Router.swift
//  Nebula
//
//  Created by Maria Wilfling on 17.01.25.
//

import SwiftUI

extension MainView {
    @Observable final class Router: RouterRepresentable {
        typealias Destination = RouterDestination

        var path: [Destination] = []
        var sheetItem: PresentationDestination?

        func push(_ destination: Destination) {
            path.append(destination)
        }

        func push(_ destinations: [Destination]) {
            path.append(contentsOf: destinations)
        }

        func pop(_ count: Int = 1) {
            for _ in 0..<count {
                path.removeLast()
            }
        }

        func present(_ destination: PresentationDestination) {
            self.sheetItem = destination
        }
    }
}
