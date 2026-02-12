//
//  ChecksDetailsBottomSheet.swift
//  Nebula
//
//  Created by Batuhan Kabaktepe on 14.11.23.
//

import SwiftUI

struct ChecksDetailsBottomView: View {
  var body: some View {
    VStack(alignment: .leading, spacing: 30) {
      headerTitle
      subtitle
      cancelButton
    }
    .padding()
    .padding()
    .background(gradient)
    .foregroundStyle(Color(\.textFillColorPrimary))
    .shadow(color: Color(red: 0.08, green: 0.35, blue: 0.69).opacity(0.25), radius: 12.5, x: 10, y: 10)
  }
}

// MARK: - Subviews
extension ChecksDetailsBottomView {
  private var headerTitle: some View {
    Text(\.check_details_bottom_view_title)
          .font(.headline1Bold)
  }

  private var subtitle: some View {
    Text(\.check_details_bottom_view_subtitle)
          .font(.bodyRegular)
  }

  private var cancelButton: some View {
    Button {
      // TODO: - delete & cancel action
    } label: {
      HStack {
        Image(systemSymbol: .xmark)
        Text(\.check_details_bottom_view_action_cancel)
      }
    }
    .buttonStyle(.secondaryButton(expansionState: .expanded))
  }

  private var gradient: some View {
      LinearGradient(
        colors: [Color(\.generalFillGradientBrandFirst), Color(\.generalFillGradientBrandSecond)],
        startPoint: .top,
        endPoint: .bottom
      )
    .clipShape(.rect(cornerRadii: .init(topLeading: 20, topTrailing: 20)))
    .ignoresSafeArea()
  }
}

#Preview {
  VStack {
    Spacer()
    ChecksDetailsBottomView()
  }
}
