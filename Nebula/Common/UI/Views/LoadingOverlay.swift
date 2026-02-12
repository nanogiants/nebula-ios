//
//  LoadingOverlay.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 06.06.23.
//

import SwiftUI

struct LoadingOverlay: View {
  var body: some View {
    ZStack {
      Rectangle()
        .fill(.ultraThinMaterial)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
      VStack(spacing: Constants.defaultSpacing) {
        ProgressView()
      }
    }
  }
}
