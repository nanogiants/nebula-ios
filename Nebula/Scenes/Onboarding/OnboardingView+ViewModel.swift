//
//  OnboardingView+ViewModel.swift
//  Nebula
//
//  Created by Maria Wilfling on 14.03.25.
//

import SwiftUI
import Factory

// MARK: - Actions

extension OnboardingView.ViewModel {
    enum Action {
        enum LanguageSelection {
            case didTapLanguageSettingsButton
            case didTapContinue
        }

        enum OnboardingStep {
            case didTapStepForwardButton
            case didTapStepBackButton
            case didTapCloseButton
        }

        case languageSelection(Action.LanguageSelection)
        case onboardingStep(Action.OnboardingStep)
        case onOpenURL(URL)
    }
}

// MARK: - ViewModel

extension OnboardingView {
    final class ViewModel: ObservableObject {
        @Injected(\.deeplinkHandler) private var deeplinkHandler
        @Injected(\.onboardingViewRouter) var router
        @Injected(\.appState) private var appState
        @Injected(\.settingsRepository) private var settingsRepository

        let onboardingSteps = OnboardingStep.allCases
        @Published var showSplashScreen = true
        @Published var onboardingPhase: OnboardingPhase = .languageSelection
        @Published var currentStep: Int = 0

        var onboardingStep: OnboardingStep {
            onboardingSteps[currentStep]
        }

        var isLastStep: Bool {
            currentStep == onboardingSteps.count - 1
        }

        var isFirstStep: Bool {
            currentStep == 0
        }

        func perform(_ action: Action) {
            switch action {
            case let .languageSelection(selection):
                switch selection {
                case .didTapLanguageSettingsButton:
                    handleDidTapLanguageSettingsButton()
                case .didTapContinue:
                    handleDidTapContinueLanguageSelection()
                }

            case let .onboardingStep(step):
                switch step {
                case .didTapStepForwardButton:
                    stepForward()
                case .didTapStepBackButton:
                    stepBack()
                case .didTapCloseButton:
                    handleDidTapCloseButton()
                }

            case let .onOpenURL(url):
                handleOnOpenURL(url)
            }
        }
    }
}

// MARK: - Language Selection

private extension OnboardingView.ViewModel {
    func handleDidTapContinueLanguageSelection() {
        onboardingPhase = .steps
    }

    func handleDidTapLanguageSettingsButton() {
        let settingsUrl = URL(string: UIApplication.openSettingsURLString)
        if let settingsUrl, UIApplication.shared.canOpenURL(settingsUrl) {
            UIApplication.shared.open(settingsUrl)
        }
    }
}

// MARK: - Onboarding Steps

private extension OnboardingView.ViewModel {
    func stepForward() {
        if !isLastStep {
            currentStep += 1
        } else {
            finishOnboarding()
        }
    }

    func stepBack() {
        if !isFirstStep {
            currentStep -= 1
        } else {
            goToLanguageSelection()
        }
    }

    func handleDidTapCloseButton() {
        finishOnboarding()
    }

    func goToLanguageSelection() {
        onboardingPhase = .languageSelection
    }

    func finishOnboarding() {
        settingsRepository.setHasSeenOnboarding(hasSeen: true)
        appState.didFinishOnboarding()
    }

    func handleOnOpenURL(_ url: URL) {
        deeplinkHandler.push(url, router: router)
    }
}
