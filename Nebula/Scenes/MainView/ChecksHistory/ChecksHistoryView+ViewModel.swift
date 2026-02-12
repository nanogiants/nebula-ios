//
//  ChecksHistoryView+ViewModel.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 20.11.23.
//

import Factory
import Combine
import KMPNativeCoroutinesAsync
import KMPNativeCoroutinesCombine
import shared
import SwiftUI

extension ChecksHistoryView {
    @Observable final class ViewModel {
    // MARK: - Dependencies
    @ObservationIgnored
    @Injected(\.checkRepository) private var checkRepository

    // MARK: - Properties
    var listSelection: ListSelectionPicker.ListSelection = .all
    var checkRequests: [CheckRequest] = []

    var filteredCheckRequests: [CheckRequest] {
      switch listSelection {
      case .all:
        checkRequests
      case .favorites:
        checkRequests.filter(\.isFavorite)
      }
    }

    private var cancellables = Set<AnyCancellable>()

    deinit {
      cancellables.removeAll()
    }

    func setupCheckRequestListener() {
      if cancellables.isEmpty {
        createPublisher(for: checkRepository.getChecks())
          .receive(on: RunLoop.main)
          .sink { error in
            print(error)
          } receiveValue: { [weak self] checkRequests in
            self?.checkRequests = checkRequests
          }
          .store(in: &cancellables)
      }
    }

    func toggleFavoriteStatus(_ checkRequest: CheckRequest) {
      Task { @MainActor in
        try? await asyncFunction(
          for: checkRepository.setCheckRequestFavoriteStatus(
            dbId: checkRequest.dbId,
            isFavorite: !checkRequest.isFavorite
          )
        )
      }
    }
  }
}
