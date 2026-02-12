//
//  ChecksDetailsCircle.swift
//  Nebula
//
//  Created by Batuhan Kabaktepe on 14.11.23.
//

import SwiftUI

struct ChecksDetailsCircleView: View {
  let progress: CGFloat

  var body: some View {
    VStack(spacing: 20) {
      progressCircleContainer
        .padding()
      progressSubtext
    }
    .padding(.vertical, 50)
  }
}

// MARK: - Subviews
extension ChecksDetailsCircleView {
  private var progressCircleContainer: some View {
    ZStack {
      backgroundCircle
      progressCircle
      progressText
    }
    .padding(.horizontal, 50)
  }

  private var backgroundCircle: some View {
    Circle()
          .stroke(Color(\.textFillColorBrand), lineWidth: 7)
      .shadow(color: Color(red: 0.06, green: 0.25, blue: 0.36).opacity(0.2), radius: 5, x: 4, y: 4)
  }

  private var progressCircle: some View {
    Circle()
      .trim(from: 0.0, to: progress / 100)
      .stroke(gradient, style: StrokeStyle(lineWidth: 10, lineCap: .round))
      .rotationEffect(.degrees(-90))
      .animation(.bouncy(duration: 0.3), value: progress)
  }

  private var progressText: some View {
    VStack(alignment: .center) {
      Text(\.check_details_progress_circle_title)
      Image(\.logo_nebula)
    }
    .multilineTextAlignment(.center)
    .font(.headline3)
    .foregroundStyle(Color(\.surfaceBackgroundColorPrimary))
  }

  private var progressSubtext: some View {
    HStack {
      Text("\(Int(progress))%")
        .fontWeight(.bold)

      Text(\.check_details_progress_circle_subtitle)
    }
    .foregroundColor(Color(\.surfaceBackgroundColorPrimary))
  }

    private var gradient: AngularGradient {
        AngularGradient(
            gradient: Gradient(colors: [Color(\.generalFillGradientBrandFirst)]),
            center: .center,
            startAngle: .degrees(270),
            endAngle: .degrees(0)
        )
    }
}

#Preview {
  ChecksDetailsCircleView(progress: 0.4)
}
