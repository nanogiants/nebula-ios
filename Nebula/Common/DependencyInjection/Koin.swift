//
//  Koin.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 08.11.23.
//

import Foundation
import shared

typealias KoinApplication = Koin_coreKoinApplication

extension KoinApplication {
  static let shared = companion.start()
}
