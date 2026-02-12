//
//  OnboardingView+Router.swift
//  Nebula
//
//  Created by Maria Wilfling on 24.03.25.
//

import Foundation

extension OnboardingView {
    @Observable final class Router: PushRouterRepresentable {
        typealias Destination = RouterDestination
        var path: [Destination] = []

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
    }
}
