//
//  NEBProgressView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 16.11.23.
//

import SwiftUI

struct NEBProgressView: View {
  let value: Double
  let total: Double

    var foregroundColor = Color(\.buttonBackgroundColorPrimaryActive)
  var backgroundColor: Color = .white
  var height: CGFloat = 12

  @State private var width: CGFloat = 0

  private var progressWidth: CGFloat {
    value * width
  }

  var body: some View {
    ZStack(alignment: .leading) {
      RoundedRectangle(cornerRadius: 6, style: .circular)
        .fill(backgroundColor)
        .frame(maxWidth: .infinity)

      RoundedRectangle(cornerRadius: 6, style: .circular)
        .fill(foregroundColor)
        .frame(width: progressWidth)
    }
    .frame(height: height)
    .readSize { size in
      width = size.width
    }
  }
}

#Preview {
  NEBProgressView(value: 0.3, total: 1)
    .padding()
}
