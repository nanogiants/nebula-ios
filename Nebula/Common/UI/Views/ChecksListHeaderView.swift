//
//  ChecksListHeaderView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 20.11.23.
//

import SFSafeSymbols
import SwiftUI

struct ChecksListHeaderView: View {
  var body: some View {
    HStack {
      Text(\.home_checks_list_view_title)
            .font(.headline2Bold)

      Spacer()

      HStack {
        Text(\.home_checks_list_view_action_search)
          .underline()

        Image(systemSymbol: .magnifyingglass)
      }
    }
    .frame(maxWidth: .infinity)
    .foregroundStyle(Color(\.surfaceBackgroundColorPrimary))
  }
}

// MARK: - Preview

#Preview {
  ChecksListHeaderView()
}
