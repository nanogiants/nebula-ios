//
//  CheckRequest+Placeholder.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 16.11.23.
//

import Foundation
import shared

extension CheckRequest {
  static let placeholder = CheckRequest(
    dbId: 5,
    requestId: UUID().uuidString,
    rawText: "Lorem ipsum asd asdomwe",
    cleanedText: "Lorem ipsum",
    state: .enqueued,
    isFavorite: true,
    result: nil
  )
}
