//
//  ChecksHistoryView+NoFavouritesPlaceholderView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 20.11.23.
//

import SFSafeSymbols
import SwiftUI

extension ChecksHistoryView {
  struct NoFavouritesPlaceholderView: View {
    var body: some View {
      VStack(spacing: 20) {
        titleView
        symbolView
        descriptionView
      }
      .padding(.horizontal, 25)
    }

    private var titleView: some View {
      Text(\.checks_history_title)
            .font(.headline2)
    }

    private var symbolView: some View {
      Image(systemSymbol: .bookmarkSlash)
        .font(.system(size: 150))
        .foregroundStyle(Color(\.textFillColorPrimary))
    }

    private var descriptionView: some View {
      Group {
        Text(\.checks_history_no_favourites_placeholder_description_first_part)
        + Text(Image(systemSymbol: .bookmark))
        + Text(\.checks_history_no_favourites_placeholder_description_second_part)
      }
      .font(.captionBold)
      .foregroundStyle(.secondary)
    }
  }
}

#Preview {
  ChecksHistoryView.NoFavouritesPlaceholderView()
}
