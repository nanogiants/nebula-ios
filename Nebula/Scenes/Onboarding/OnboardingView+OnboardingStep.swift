//
//  OnboardingView+OnboardingStep.swift
//  Nebula
//
//  Created by Maria Wilfling on 14.03.25.
//

import SwiftUI
import shared

enum OnboardingPhase {
    case languageSelection
    case steps
}

enum OnboardingStep: Int, CaseIterable {
    case step1
    case step2
    case step3
    case step4
}

extension OnboardingStep {
    var headerText: String {
        switch self {
        case .step1:
            String(\.onboarding_step1_title)
        case .step2:
            String(\.onboarding_step2_title)
        case .step3:
            String(\.onboarding_step3_title)
        case .step4:
            String(\.onboarding_step4_title)
        }
    }

    var descriptionText: String {
        switch self {
        case .step1:
            String(\.onboarding_step1_description)
        case .step2:
            String(\.onboarding_step2_description)
        case .step3:
            String(\.onboarding_step3_description)
        case .step4:
            String(\.onboarding_step4_description)
        }
    }

    var hintText: AttributedString? {
        switch self {
        case .step1, .step2:
            return nil
        case .step3:
            if let url = DeeplinkPath.offlineArticleAppFunctionality.url {
                return AttributedString(
                    text: String(\.onboarding_step3_disclaimer),
                    clickablePart: String(\.onboarding_step3_disclaimer_clickable_part),
                    url: url,
                    foregroundColor: Color(\.textFillColorBrand),
                    underlined: true
                )
            } else {
                return nil
            }
        case .step4:
            if let url = DeeplinkPath.offlineArticlePartners.url {
                return AttributedString(
                    text: String(\.onboarding_step4_clickable_part),
                    clickablePart: String(\.onboarding_step4_clickable_part),
                    url: url,
                    foregroundColor: Color(\.textFillColorBrand),
                    underlined: true
                )
            } else {
                return nil
            }
        }
    }
}
