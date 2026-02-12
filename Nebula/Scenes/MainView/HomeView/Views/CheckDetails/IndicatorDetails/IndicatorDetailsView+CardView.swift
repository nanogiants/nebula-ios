//  IndicatorDetailsView+CardView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 16.11.23.

import SwiftUI

extension IndicatorDetailsView {
  struct CardView: View {
    let indicator: FakeNewsIndicator

    var body: some View {
      VStack {
        Image(\.article_placeholder)
          .resizable()
          .aspectRatio(contentMode: .fill)

        VStack(alignment: .leading, spacing: 8) {
          Image(.Icons.warning)
          Text(indicator.title)
                .font(.bodyBold)
          Text(indicator.informationText)
            .font(.body)
            .padding(.bottom, 5)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .padding([.horizontal, .bottom], 24)
      }
      .background(.white)
      .cornerRadius(16)
      .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 2)
      .padding()
      .frame(maxHeight: .infinity, alignment: .top)
    }
  }
}

#Preview {
  IndicatorDetailsView.CardView(indicator: .content)
}
