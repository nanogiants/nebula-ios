//
//  StringResourceFormatter.swift
//  Nebula
//

import Foundation
import shared
import SwiftUI

typealias L10n = StringResourceFormatter

enum StringResourceFormatter {
  private static let formatter = KoinApplication.shared.koin.stringResourceFormatter

  static func string(
    for keyPath: KeyPath<SharedRes.strings, ResourcesStringResource>
  ) -> String {
    let resource = SharedRes.strings()[keyPath: keyPath]
    return formatter.getString(resId: resource)
  }

  static func string(
    for resource: ResourcesStringResource
  ) -> String {
    formatter.getString(resId: resource)
  }

  static func string(
    for keyPath: KeyPath<SharedRes.strings, ResourcesStringResource>,
    with parameters: [String]
  ) -> String {
    let resource = SharedRes.strings()[keyPath: keyPath]
    return formatter.getString(resId: resource, args: parameters)
  }
}
