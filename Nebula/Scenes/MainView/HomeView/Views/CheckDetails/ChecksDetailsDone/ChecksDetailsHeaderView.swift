//
//  ChecksDetailsHeaderSheet.swift
//  Nebula
//
//  Created by Batuhan Kabaktepe on 14.11.23.
//

import SwiftUI

struct ChecksDetailsHeaderView: View {
  let title: String
  let varacityScore: Double

  var body: some View {
    VStack(alignment: .leading, spacing: 15) {
      headerText
      scannedText
      progressView
    }
    .padding()
    .background(
      gradient
        .shadow(color: Color(red: 0.08, green: 0.35, blue: 0.69).opacity(0.25), radius: 12.5, x: 10, y: 10)
    )
  }
}

// MARK: - Subviews
extension ChecksDetailsHeaderView {
  private var headerText: some View {
    Text(\.check_details_header_view_title)
      .font(.headline2Bold)
      .foregroundStyle(Color(\.textFillColorPrimary))
  }

  private var scannedText: some View {
    Text(title)
          .font(.headline1Bold)
      .foregroundStyle(Color(\.textFillColorPrimary))
      .lineLimit(3, reservesSpace: true)
  }

  private var progressView: some View {
    VStack(alignment: .leading) {
      NEBProgressView(value: varacityScore, total: 1)

      Text(\.check_details_header_view_progress_text, args: String(Int(varacityScore * 100)))
            .font(.bodyRegular)
        .foregroundStyle(Color(\.textFillColorPrimary))
    }
  }

  private var gradient: some View {
    LinearGradient(
      colors: [Color(\.generalFillGradientBrandFirst), Color(\.generalFillGradientBrandSecond)],
      startPoint: .top,
      endPoint: .bottom
    )
    .clipShape(.rect(cornerRadii: .init(bottomLeading: 20, bottomTrailing: 20)))
    .ignoresSafeArea(.all, edges: .top)
  }
}

#Preview {
  VStack {
    ChecksDetailsHeaderView(
      title: "Ronaldo will Kinderkrankenhaus bauen",
      varacityScore: 0.3
    )
    Spacer()
  }
}
