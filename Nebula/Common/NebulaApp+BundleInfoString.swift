//
//  NebulaApp+BundleInfoString.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 16.07.23.
//

import Foundation

enum BundleInfoString {
  /// Get the value behind the Info.plist
  static func forKey(_ key: BundleInfoString.Key) -> String? {
    guard let info = infoForKey[key.rawValue] else {
      return nil
    }
    return info as? String
  }
}

// MARK: - Helper

extension BundleInfoString {
  /// Keys defined in Info.plist
  enum Key: String, CaseIterable {
    // Services
    case sentryDsn = "SentryDSN"

    // Network
    case serverScheme = "ServerScheme"
    case serverHost = "ServerHost"
  }

  private static var infoForKey: [String: Any] {
    if let dict = Bundle.main.infoDictionary {
      return dict
    }
    fatalError("Plist file not found")
  }
}
