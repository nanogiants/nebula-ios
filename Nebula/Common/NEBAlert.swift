//
//  NEBAlert.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 09.11.23.
//

import Foundation
import SwiftUI

struct NEBAlertItem {
  let title: String
  let isPresented: Binding<Bool>
  let actions: any View
  let message: any View

  init<A, M>(
    title: String,
    isPresented: Binding<Bool>,
    @ViewBuilder actions: () -> A,
    @ViewBuilder message: () -> M
  ) where A: View, M: View {
    self.title = title
    self.isPresented = isPresented
    self.actions = actions()
    self.message = message()
  }
}

extension View {
  @ViewBuilder
  func showAlert(withItem item: NEBAlertItem?) -> some View {
    if let item {
      self
        .alert(item.title, isPresented: item.isPresented, actions: { AnyView(item.actions) }, message: { AnyView(item.actions) })
    } else {
      self
    }
  }
}
