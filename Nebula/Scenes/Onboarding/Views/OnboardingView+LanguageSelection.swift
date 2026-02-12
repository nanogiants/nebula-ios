//
//  OnboardingView+LanguageSelection.swift
//  Nebula
//
//  Created by Maria Wilfling on 24.03.25.
//

import SwiftUI
import shared
import Lottie

extension OnboardingView {
    struct LanguageSelectionView: View {
        @Environment(\.colorScheme) private var colorScheme
        @EnvironmentObject private var viewModel: ViewModel

        var body: some View {
            content
                .frame(maxHeight: .infinity)
                .background( Color(\.surfaceBackgroundColorPrimary))
                .ignoresSafeArea()
        }
    }
}

// MARK: - Content

private extension OnboardingView.LanguageSelectionView {
    var content: some View {
        VStack {
            Spacer()
            lottieView
            bottomSheetView
        }
    }
}

// MARK: - Views

private extension OnboardingView.LanguageSelectionView {
    var lottieView: some View {
        LottieView {
            try await OnboardingAnimation.languageSelection.dotLottieFile(for: colorScheme)
        }
        .playing(loopMode: .loop)
    }

    var bottomSheetView: some View {
        VStack(alignment: .leading, spacing: 32) {
            VStack(alignment: .leading, spacing: 24) {
                headerTextView
                descriptionTextView
            }
            buttonView
        }
        .padding(32)
        .background {
            UnevenRoundedRectangle(
                cornerRadii: .init(
                    topLeading: 0,
                    bottomLeading: 0,
                    bottomTrailing: 0,
                    topTrailing: 24),
                style: .continuous)
            .foregroundStyle(Color(\.surfaceBackgroundColorSecondary))
        }
    }

    var headerTextView: some View {
        Text(\.onboarding_language_selection_headline)
            .font(.headline2Bold)
            .lineSpacing(for: .headline2Bold)
            .foregroundStyle(Color(\.textFillColorPrimary))
    }

    var descriptionTextView: some View {
        Text(\.onboarding_language_selection_description)
            .font(.bodyRegular)
            .lineSpacing(for: .bodyRegular)
            .foregroundStyle(Color(\.textFillColorPrimary))
    }

    var buttonView: some View {
        VStack(spacing: 16) {
            Button(String(\.onboarding_language_selection_to_settings_action)) {
                viewModel.perform(.languageSelection(.didTapLanguageSettingsButton))
            }
            .buttonStyle(.secondaryButton(expansionState: .expanded))

            Button(String(\.action_next)) {
                viewModel.perform(.languageSelection(.didTapContinue))
            }
            .buttonStyle(.primaryButton(expansionState: .expanded))
        }
    }
}

// MARK: - Preview

#Preview {
    OnboardingView.LanguageSelectionView()
}
