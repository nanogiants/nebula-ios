//
//  SettingsView+VersionView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 24.08.23.
//

import SwiftUI

extension SettingsView {
  struct VersionView: View {
    let version: String

    var body: some View {
      Text("Version: \(version)")
        .font(.subheadline)
        .foregroundColor(.secondary)
    }
  }
}

struct VersionView_Previews: PreviewProvider {
    static var previews: some View {
      SettingsView.VersionView(version: "1.0.0 (3)")
    }
}
