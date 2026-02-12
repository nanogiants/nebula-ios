//
//  SettingsView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 24.08.23.
//

import SFSafeSymbols
import SwiftUI

struct SettingsView: View {
  @Environment(\.dismiss) private var dismiss
  @State private var developerMenuIsShown = false

  var body: some View {
    NavigationStack {
      VStack {
        Spacer()
      }
      .safeAreaInset(edge: .bottom, alignment: .center, spacing: 10) {
        versionView
      }
      .navigationTitle(String(\.settings_title))
      .navigationDestination(isPresented: $developerMenuIsShown) {
        DeveloperMenuView()
      }
    }
  }
}

extension SettingsView {
  // MARK: - Computed Properties (Views)
  private var versionView: some View {
    let versionString = "\(Bundle.main.appVersionLong) (\(Bundle.main.appBuild))"
    return VersionView(version: versionString)
      .padding()
      .onLongPressGesture(perform: showDeveloperView)
  }
}

#if DEBUG || STAGING
extension SettingsView {
  func showDeveloperView() {
    developerMenuIsShown = true
  }
}
#endif

struct SettingsView_Previews: PreviewProvider {
  static var previews: some View {
    SettingsView()
  }
}
