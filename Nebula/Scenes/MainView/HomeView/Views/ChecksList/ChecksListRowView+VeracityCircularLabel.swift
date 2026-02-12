//
//  ChecksListRowView+VeracityCircularLabel.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 13.11.23.
//

import SwiftUI

extension ChecksListRowView {
  struct VeracityScoreCircularLabel: View {
    let veracityScore: Double?

    private var internalVeracityScore: Double? {
      guard let veracityScore else { return nil }
      return (veracityScore > 1.0 ? 1.0 : veracityScore) * 100
    }

    var body: some View {
      ZStack {
        Circle()
          .stroke(Color(red: 0.96, green: 0.96, blue: 0.96), lineWidth: 5)
          .shadow(color: Color(red: 0.06, green: 0.25, blue: 0.36).opacity(0.2), radius: 5, x: 4, y: 4)

        if let internalVeracityScore {
          Circle()
            .trim(from: 0.0, to: internalVeracityScore)
            .stroke(Color(\.progressbarTrackColorActive), lineWidth: 5)
            .rotationEffect(Angle(degrees: -90))

          Text(String(format: "%.0f%", internalVeracityScore.rounded()))
            .font(.bodyRegular)
            .foregroundStyle(Color(\.progressbarTrackColorActive))
        } else {
          ProgressView()
        }
      }
      .padding(5)
      .frame(minHeight: 40, maxHeight: 80)
    }
  }
}

#Preview {
  ChecksListRowView.VeracityScoreCircularLabel(veracityScore: 0.75)
    .frame(width: 100, height: 100)
}

@available(iOS 17, *)
#Preview(traits: .fixedLayout(width: 100, height: 100)) {
  ChecksListRowView.VeracityScoreCircularLabel(veracityScore: 0.75)
}
