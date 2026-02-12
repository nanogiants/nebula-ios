//
//  Colors+Extensions.swift
//  Nebula
//

import Foundation
import shared
import SwiftUI

extension Color {
  init(_ keyPath: KeyPath<SharedRes.colors, ResourcesColorResource>) {
    let resId = SharedRes.colors()[keyPath: keyPath]
    self = Color(ColorProvider().getColor(resId: resId))
  }
}
