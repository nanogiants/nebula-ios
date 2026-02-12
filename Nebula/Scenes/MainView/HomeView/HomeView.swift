//
//  ContentView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 13.04.23.
//

import Factory
import SFSafeSymbols
import SwiftUI
import PhotosUI
import shared

struct HomeView: View {
  @State var viewModel = ViewModel()

  var body: some View {
    VStack(spacing: 0) {
      TopView(didChoosePhoto: viewModel.handlePhotoPickerItem)

      if viewModel.checkRequests.isEmpty {
        EmptyListPlaceholderView(didChoosePhoto: viewModel.handlePhotoPickerItem)
      } else {
        ChecksListView(
          checkRequests: viewModel.checkRequests,
          toggleFavorite: viewModel.toggleFavoriteStatus
        )
      }
    }
    .frame(maxHeight: .infinity, alignment: .top)
    .background(Color(\.surfaceBackgroundColorPrimary))
    .onChange(of: viewModel.photoPickerItem) { _, newValue in
        viewModel.handlePhotoPickerItem(newValue)
    }
    .onChange(of: viewModel.error) { _, newValue in
        viewModel.handleError(newValue)
    }
    .showAlert(withItem: viewModel.errorAlertItem)
  }
}

// MARK: - Preview

#Preview {
  HomeView()
}
