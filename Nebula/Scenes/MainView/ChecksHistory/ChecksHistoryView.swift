//
//  ChecksHistoryView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 09.11.23.
//

import SFSafeSymbols
import SwiftUI

struct ChecksHistoryView: View {
  @State private var viewModel = ViewModel()

  var body: some View {
    VStack(spacing: 0) {
      ChecksListHeaderView()
        .padding(.horizontal, 25)
        .padding(.top, 25)

      Spacer()
        .frame(height: Constants.defaultSpacing)

      ListSelectionPicker(selection: $viewModel.listSelection)
        .padding(.horizontal, 25)

      if viewModel.filteredCheckRequests.isEmpty && viewModel.listSelection == .favorites {
        VStack {
          NoFavouritesPlaceholderView()
            .animation(.none, value: viewModel.listSelection)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
      } else {
        ScrollView {
          VStack(spacing: Constants.defaultSpacing) {
            ForEach(viewModel.filteredCheckRequests, id: \.dbId) { checkRequest in
              ChecksListRowView(
                checkRequest: checkRequest,
                toggleFavorite: viewModel.toggleFavoriteStatus
              )
              .transition(.opacity)
            }
          }
          .padding(25)
        }
      }
    }
    .onAppear(perform: viewModel.setupCheckRequestListener)
    .navigationBarBackButton(color: Color(\.textFillColorPrimary)) {
      VStack(alignment: .leading) {
        // TODO: Remove custom backbutton handling
        Text("Back")
          .fontWeight(.bold)
      }
      .font(.subheadline)
    }
  }
}

#Preview {
  ListSelectionPicker(selection: .constant(.all))
}
