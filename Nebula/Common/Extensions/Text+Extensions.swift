//
//  Text+Extensions.swift
//  Nebula
//

import shared
import SwiftUI

extension Text {
  init(_ keyPath: KeyPath<SharedRes.strings, ResourcesStringResource>) {
    self.init(StringResourceFormatter.string(for: keyPath))
  }

  init(_ keyPath: KeyPath<SharedRes.strings, ResourcesStringResource>, args: [String]) {
    self.init(StringResourceFormatter.string(for: keyPath, with: args))
  }

  init(_ keyPath: KeyPath<SharedRes.strings, ResourcesStringResource>, args: String...) {
    self.init(StringResourceFormatter.string(for: keyPath, with: args))
  }
}
