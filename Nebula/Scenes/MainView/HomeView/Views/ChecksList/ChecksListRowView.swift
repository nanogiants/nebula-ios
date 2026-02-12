//
//  HomeView+ChecksListRowView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 09.11.23.
//

import shared
import SwiftUI

struct ChecksListRowView: View {
  let checkRequest: CheckRequest
  let toggleFavorite: (CheckRequest) -> Void

  var body: some View {
    HStack(alignment: .top) {
      VeracityScoreCircularLabel(veracityScore: checkRequest.result?.veracityScore)

      Spacer()
        .frame(width: 20)

      VStack(alignment: .leading) {
        Text(checkRequest.rawText ?? "")
          .lineLimit(2, reservesSpace: true)
          .font(.bodyRegular)
        Text(checkRequest.dbId.description)
          .font(.headline)
          .foregroundColor(Color(red: 0.02, green: 0.06, blue: 0.12))
      }
      .frame(maxWidth: .infinity, alignment: .leading)

      Image(systemSymbol: checkRequest.isFavorite ? .bookmarkFill : .bookmark)
            .foregroundColor(Color(\.iconFillColorNeutral))
        .onTapGesture { toggleFavorite(checkRequest) }
    }
    .padding(15)
    .background(.white)
    .cornerRadius(16)
    .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 2)
  }
}

#Preview {
  let checkRequest = CheckRequest(
    dbId: 1,
    requestId: UUID().uuidString,
    rawText: "Schwere Ostsee-Sturmflut Copyright",
    cleanedText: "Schwere Ostsee-Sturmflut",
    state: .done,
    isFavorite: true,
    result: nil
  )

  return ChecksListRowView(checkRequest: checkRequest, toggleFavorite: { _ in })
}
