//
//  NebulaApp.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 13.04.23.
//

import Sentry
import SwiftUI
import Factory

@main
struct NebulaApp: App {
    @ObservationIgnored
    @Injected(\.appState) private var appState
    var body: some Scene {
        WindowGroup {
            ZStack {
                switch appState.viewState {
                case .onboarding:
                    OnboardingView()
                case .home:
                    MainView()
                }
            }
            .preferredColorScheme(.light)
        }
    }

    // MARK: - Init
    init() {
        //    setupSentry()
    }
}

extension NebulaApp {
    private func setupSentry() {
        guard let sentryDsn = BundleInfoString.forKey(.sentryDsn) else { return }
        SentrySDK.start { options in
            options.dsn = sentryDsn
            options.debug = true
            options.enableTracing = true
            options.attachViewHierarchy = true
            options.enablePreWarmedAppStartTracing = true
            options.enableMetricKit = true
            options.enableTimeToFullDisplayTracing = true
            options.swiftAsyncStacktraces = true
        }
    }
}
