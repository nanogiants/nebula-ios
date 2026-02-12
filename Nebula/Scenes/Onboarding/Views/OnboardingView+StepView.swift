//
//  OnboardingView+StepView.swift
//  Nebula
//
//  Created by Maria Wilfling on 24.03.25.
//

import SwiftUI
import shared
import Lottie

extension OnboardingView {
    struct StepView: View {
        @Environment(\.colorScheme) private var colorScheme
        @EnvironmentObject private var viewModel: ViewModel

        var body: some View {
            content
                .frame(maxHeight: .infinity)
                .background( Color(\.surfaceBackgroundColorPrimary))
                .ignoresSafeArea()
                .safeAreaInset(edge: .top, spacing: 16) {
                    titleView
                }
        }
    }
}

// MARK: - Content

private extension OnboardingView.StepView {
    var content: some View {
        VStack(spacing: 0) {
            Spacer()
            imageView
                .padding(.top, 85)
            bottomSheetView
        }
    }
}

// MARK: - Views

private extension OnboardingView.StepView {
    @ViewBuilder
    var imageView: some View {
        switch viewModel.onboardingStep {
        case .step1:
            lottieView(animation: OnboardingAnimation.onboarding1)
        case .step2:
            lottieView(animation: OnboardingAnimation.onboarding2)
        case .step3:
            lottieView(animation: OnboardingAnimation.onboarding3)
        case .step4:
            Image(\.partners)
        }
    }

    @ViewBuilder
    var titleView: some View {
        HStack {
            Text(\.onboarding_introduction)
                .foregroundStyle(Color(\.textFillColorPrimary))

            Spacer()

            Button {
                viewModel.perform(.onboardingStep(.didTapCloseButton))
            } label: {
                Image(systemSymbol: .xmark)
                    .foregroundStyle(Color(\.textFillColorPrimary))
                    .padding(12)
                    .background {
                        Circle()
                            .fill(Color(\.iconBackgroundColorNeutral))
                    }
            }
        }
        .font(.bodyRegular)
        .padding(.horizontal, 20)
    }

    var bottomSheetView: some View {
        VStack(alignment: .leading, spacing: 24) {
            PageIndicator(pageCount: viewModel.onboardingSteps.count, currentPage: $viewModel.currentStep)

            headerTextView

            VStack(alignment: .leading, spacing: 12) {
                descriptionTextView

                if viewModel.onboardingStep.hintText != nil {
                    hintTextView
                }
            }

            buttonView
                .padding(.top, 8)
        }
        .padding(32)
        .background {
            UnevenRoundedRectangle(cornerRadii: .init(
                topLeading: 0,
                bottomLeading: 0,
                bottomTrailing: 0,
                topTrailing: 24),
                                   style: .continuous)
            .foregroundStyle(Color(\.surfaceBackgroundColorSecondary))
        }
    }

    @ViewBuilder
    var buttonView: some View {
        HStack(spacing: 16) {
            backButton
            nextButton
        }
    }

    var nextButton: some View {
        Button(String(\.action_next)) {
            viewModel.perform(.onboardingStep(.didTapStepForwardButton))
        }
        .buttonStyle(.primaryButton(expansionState: .expanded))
    }

    var backButton: some View {
        Button(action: {
            viewModel.perform(.onboardingStep(.didTapStepBackButton))
        }, label: {
            Image(systemSymbol: .chevronLeft)
        })
        .buttonStyle(.secondaryButton(expansionState: .circular))
    }

    var headerTextView: some View {
        Text(viewModel.onboardingStep.headerText)
            .font(.headline2Bold)
            .lineSpacing(for: .headline2Bold)
            .foregroundStyle(Color(\.textFillColorPrimary))
    }

    var descriptionTextView: some View {
        Text(viewModel.onboardingStep.descriptionText)
            .font(.bodyRegular)
            .lineSpacing(for: .bodyRegular)
            .foregroundStyle(Color(\.textFillColorPrimary))
    }

    @ViewBuilder
    var hintTextView: some View {
        if let hintText = viewModel.onboardingStep.hintText {
            Text(hintText)
                .font(.explanatoryRegular)
                .lineSpacing(for: .explanatoryRegular)
                .foregroundStyle(Color(\.textFillColorBrand))
        }
    }

    func lottieView(animation: OnboardingAnimation) -> some View {
        LottieView {
            try await animation.dotLottieFile(for: colorScheme)
        }
        .playing(loopMode: .loop)
    }
}

// MARK: - Preview

#Preview {
    OnboardingView.StepView()
}
