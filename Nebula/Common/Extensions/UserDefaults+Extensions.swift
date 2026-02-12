//
//  UserDefaults+Shared.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 24.08.23.
//

import Foundation
import SwiftUI

extension UserDefaults {
  static var shared: UserDefaults {
    // swiftlint:disable:next force_unwrapping
    UserDefaults(suiteName: "group.de.nanogiants.nebula")!
  }
}

extension String {
  // Onboarding
  static var kHasSeenOnboarding: String { "kHasSeenOnboarding" }
}
