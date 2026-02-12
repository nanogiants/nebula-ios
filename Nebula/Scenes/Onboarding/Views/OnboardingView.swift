//
//  OnboardingView.swift
//  Nebula
//
//  Created by Maria Wilfling on 14.03.25.
//

import SwiftUI
import Lottie
import shared

struct OnboardingView: View {
    @Environment(\.colorScheme) private var colorScheme
    @StateObject var viewModel = OnboardingView.ViewModel()

    var body: some View {
        NavigationStack(path: $viewModel.router.path) {
            content
                .navigationDestination(for: RouterDestination.self, destination: \.view)
        }
    }
}

// MARK: - Content

private extension OnboardingView {
    var content: some View {
        ZStack {
            pageContent
                .environmentObject(viewModel)

            if viewModel.showSplashScreen {
                SplashScreenView()
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                viewModel.showSplashScreen = false
            }
        }
        .environment(\.openURL, OpenURLAction { url in
            viewModel.perform(.onOpenURL(url))
            return .handled
        })
    }
}

// MARK: - Views

private extension OnboardingView {
    @ViewBuilder
    var pageContent: some View {
        switch viewModel.onboardingPhase {
        case .languageSelection:
            OnboardingView.LanguageSelectionView()
        case .steps:
            OnboardingView.StepView()
        }
    }
}

// MARK: - Preview

#Preview {
    OnboardingView()
}
