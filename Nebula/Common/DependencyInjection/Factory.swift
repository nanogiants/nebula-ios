//
//  NebulaApp+DependencyInjection.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 09.11.23.
//

import Factory
import shared

extension Container {
    var mainViewRouter: Factory<MainView.Router> {
        Factory(self) {
            MainView.Router()
        }
        .shared
    }

    var onboardingViewRouter: Factory<OnboardingView.Router> {
        Factory(self) {
            OnboardingView.Router()
        }
        .shared
    }

    var appState: Factory<AppState> {
        Factory(self) {
            AppState()
        }
        .singleton
    }

    var deeplinkHandler: Factory<DeeplinkHandlerProtocol> {
        Factory(self) {
            DeeplinkHandler()
        }
        .cached
    }
}

// MARK: - Repositories

extension Container {
    var checkRepository: Factory<CheckRepository> {
        self {
            KoinApplication.shared.koin.checkRepository
        }
    }

    var settingsRepository: Factory<SettingsRepository> {
        self {
            KoinApplication.shared.koin.settingsRepository
        }
    }
}

// MARK: - Pipelines

extension Container {
    var checkPipeline: Factory<CheckPipeline> {
        self {
            KoinApplication.shared.koin.checkPipeline
        }
    }
}
