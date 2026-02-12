//
//  NebulaApp+AppState.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 04.04.24.
//

import Factory
import Foundation

@Observable final class AppState {
    private(set) var viewState: ViewState

    init() {
        let settingsRepository = Container.shared.settingsRepository.resolve()
        if !settingsRepository.getHasSeenOnboarding() {
            self.viewState = .onboarding
        } else {
            self.viewState = .home
        }
    }

    func didFinishOnboarding() {
        switchState(to: .home)
    }

    private func switchState(to viewState: ViewState) {
        DispatchQueue.main.async {
            self.viewState = viewState
        }
    }

    @MainActor
    func switchState(to viewState: ViewState) async {
        self.viewState = viewState
    }
}

// MARK: - ViewState

extension AppState {
    enum ViewState: Equatable {
        case onboarding
        case home
    }
}
