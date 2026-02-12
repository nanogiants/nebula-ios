//
//  NEBNavigationBarBackbutton.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 16.11.23.
//

import SFSafeSymbols
import SwiftUI

struct NEBNavigationBarBackbutton<ButtonLabel: View>: ViewModifier {
  @Environment(\.layoutDirection) private var layoutDirection
  @Environment(\.dismiss) private var dismiss

  let color: Color
  let label: ButtonLabel

  private var backButton: some View {
    Button(action: dismiss.callAsFunction) {
      HStack {
        Image(systemSymbol: layoutDirection == .leftToRight ? .chevronBackward : .chevronForward)
        label
      }
    }
    .tint(color)
  }

  func body(content: Content) -> some View {
    content
      .toolbar {
        ToolbarItem(placement: .topBarLeading, content: {
          backButton
            .navigationBarBackButtonHidden()
        })
      }
  }
}

extension View {
  func navigationBarBackButton<Content: View>(color: Color, label: @escaping () -> Content) -> some View {
    self.modifier(NEBNavigationBarBackbutton(color: color, label: label()))
  }
}

#Preview {
  Color.blue
    .navigationBarBackButton(color: .white) {
      Text("Back")
    }
}
