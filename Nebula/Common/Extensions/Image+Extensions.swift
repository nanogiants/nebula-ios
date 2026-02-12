//
//  Image+Extensions.swift
//  Nebula
//

import Foundation
import shared
import SwiftUI

extension Image {
  init(_ keyPath: KeyPath<SharedRes.images, ResourcesImageResource>) {
    let res = SharedRes.images()[keyPath: keyPath]
    self = Image(uiImage: res.toUIImage() ?? UIImage())
  }

init (_ resource: ResourcesImageResource) {
    self = Image(uiImage: resource.toUIImage() ?? UIImage())
    }
}
