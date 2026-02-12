//
//  ChecksDetailsHeaderView+IndicatorCardView.swift
//  Nebula
//
//  Created by Claudius Kockelmann on 16.11.23.
//

import SwiftUI

private typealias Locale = L10nOld.FakeNewsIndicator
// Just a placeholder for now, the indicators will come from the backend in the near futues.
enum FakeNewsIndicator: CaseIterable {
  case layout
  case content
  case emoji

  var title: String {
    switch self {
    case .layout:
      return Locale.Layout.title
    case .content:
      return Locale.Content.title
    case .emoji:
      return Locale.Emoji.title
    }
  }

  var informationText: String {
    switch self {
    case .layout:
      return Locale.Layout.informationText
    case .content:
      return Locale.Content.informationText
    case .emoji:
      return Locale.Emoji.informationText
    }
  }

  var buttonTitle: String {
    switch self {
    case .layout:
      return Locale.Layout.buttonTitle
    case .content:
      return Locale.Content.buttonTitle
    case .emoji:
      return Locale.Emoji.buttonTitle
    }
  }
}

extension ChecksDetailsView {
  struct IndicatorCardView: View {
    let title: String
    let informationText: String
    let buttonTitle: String
    let action: () -> Void

    var body: some View {
      VStack(alignment: .leading, spacing: 8) {
        Image(.Icons.warning)
              .foregroundStyle(Color(\.textFillColorPrimary))
        Text(title)
              .font(.bodyBold)
        Text(informationText)
              .font(.bodyRegular)
          .padding(.bottom, 5)
        Button(action: action) {
          Label(buttonTitle, systemImage: "plus.circle")
                .font(.captionRegular)
            .padding(.vertical, -5)
        }
        .buttonStyle(.primaryButton(expansionState: .normal))
      }
      .padding(.horizontal, 24)
      .padding(.top, 16)
      .padding(.bottom, 27)
      .background(.white)
      .cornerRadius(16)
      .shadow(color: Color(red: 0.03, green: 0.17, blue: 0.36).opacity(0.12), radius: 8, x: 0, y: 4)
      .padding(.vertical, 10)
    }
  }
}

#Preview {
  ChecksDetailsView.IndicatorCardView(
    title: "Aufmerksamkeitserregendes Layout",
    informationText: "Durch Farben, Großschreibung oder Emojis soll Aufmerksamkeit erreicht werden. Es wirkt unseriös",
    buttonTitle: "Details ansehen",
    action: {}
  )
}
