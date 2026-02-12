//
//  HomeView+EmptyListPlaceholderView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 09.11.23.
//

import Lottie
import PhotosUI
import shared
import SwiftUI

extension HomeView {
  struct EmptyListPlaceholderView: View {
    @Environment(\.colorScheme) private var colorScheme
    @State private var photosPickerItem: PhotosPickerItem?
    let didChoosePhoto: (PhotosPickerItem?) -> Void

    var body: some View {
      VStack(alignment: .leading, spacing: 25) {
        LottieView {
          try await GeneralAnimation.search.dotLottieFile(for: colorScheme)
        }
        .playing(loopMode: .loop)

        Text(\.home_empty_list_placeholder_title)
              .font(.headline2Bold)

        Text(\.home_empty_list_placeholder_subtitle)

        PhotosPicker(
          selection: $photosPickerItem,
          matching: .any(of: [.screenshots, .images, .not(.livePhotos)])
        ) {
          HStack {
            Image(systemSymbol: .arrowUp)
            Text(\.home_empty_list_placeholder_action)
              .font(.bodyRegular)
          }
          .contentShape(.rect)
        }
        .buttonStyle(.primaryButton(expansionState: .expanded))
        .onChange(of: photosPickerItem) { _, item in
          guard let item else { return }
          didChoosePhoto(item)
        }
      }
      .padding([.horizontal, .bottom], 24)
      .padding(.top, 14)
      .background(.white)
      .cornerRadius(16)
      .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 2)
      .padding(25)
    }
  }
}

#Preview {
  HomeView.EmptyListPlaceholderView(didChoosePhoto: { _ in })
}
