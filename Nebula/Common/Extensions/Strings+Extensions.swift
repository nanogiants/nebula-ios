//
//  Strings+Extensions.swift
//  Nebula
//

import Foundation
import shared

extension String {
  init(_ keyPath: KeyPath<SharedRes.strings, ResourcesStringResource>) {
    self = StringResourceFormatter.string(for: keyPath)
  }
}
