//
//  Button+Extensions.swift
//  Nebula
//

import Foundation
import shared
import SwiftUI

extension Button {
  init(
    _ keyPath: KeyPath<SharedRes.strings, ResourcesStringResource>,
    role: ButtonRole? = nil,
    action: @escaping () -> Void
  ) where Label == Text {
    self.init(String(keyPath), role: nil, action: action)
  }

  init(
    _ keyPath: KeyPath<SharedRes.strings, ResourcesStringResource>,
    args: String...,
    role: ButtonRole? = nil,
    action: @escaping () -> Void
  ) where Label == Text {
    self.init(StringResourceFormatter.string(for: keyPath, with: args), role: role, action: action)
  }
}
