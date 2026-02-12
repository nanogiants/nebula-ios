//
//  AnimationAsset+Extensions.swift
//  Nebula
//

import Lottie
import shared
import SwiftUI

/// A helper protocol to load a Lottie file from the resources.
/// This is used to load the correct Lottie file based on the
///  current color scheme from the `ResourcesFileResouce` from the shared module.
protocol LottieLoadable {
    /// Needed to conform to `shared.AnimationAsset` interface.
    func getResource(isDarkTheme: Bool) -> ResourcesFileResource

    /// Loads the Lottie file for the given color scheme.
    func dotLottieFile(for colorScheme: ColorScheme) async throws -> DotLottieFile
}

extension LottieLoadable {
    func dotLottieFile(for colorScheme: ColorScheme) async throws -> DotLottieFile {
        let url = self.getResource(isDarkTheme: colorScheme == .dark).url
        return try await DotLottieFile.loadedFrom(url: url)
    }
}

extension GeneralAnimation: LottieLoadable {}
extension OnboardingAnimation: LottieLoadable {}
