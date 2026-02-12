//
//  RoundedNavigationTitle+ViewModifier.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 30.05.23.
//

import SwiftUI

extension View {
  func roundedNavigationTitle() -> some View {
    modifier(RoundedNavigationTitle())
  }
}

struct RoundedNavigationTitle: ViewModifier {
  init() {
    let largeTitleFont = UIFont.preferredFont(forTextStyle: .largeTitle)
    let titleFont = UIFont(
      descriptor: largeTitleFont.fontDescriptor.withDesign(.rounded)?.withSymbolicTraits(.traitBold) ?? largeTitleFont.fontDescriptor,
      size: largeTitleFont.pointSize
    )
    UINavigationBar.appearance().largeTitleTextAttributes = [.font: titleFont]
  }

  func body(content: Content) -> some View {
    content
  }
}
