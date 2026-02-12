//
//  SpalshScreenView.swift
//  Nebula
//
//  Created by Maria Wilfling on 17.03.25.
//

import SwiftUI
import shared

struct SplashScreenView: View {
    var body: some View {
        content
            .ignoresSafeArea()
    }
}

// MARK: - Content

private extension SplashScreenView {
    var content: some View {
        ZStack {
            gradientBackgroundView
            logoCirclesBackgroundImage
            logo
        }
    }
}

// MARK: - Views

private extension SplashScreenView {
    var gradientBackgroundView: some View {
        LinearGradient(
            colors: [
                Color(\.generalFillGradientBrandFirst),
                Color(\.generalFillGradientBrandSecond)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    var logoCirclesBackgroundImage: some View {
        Image(\.splashscreen_circles)
            .resizable()
            .aspectRatio(contentMode: .fit)
    }

    var logo: some View {
        Image(\.logo_splashscreen)
    }
}

// MARK: - Preview

#Preview {
    SplashScreenView()
}
