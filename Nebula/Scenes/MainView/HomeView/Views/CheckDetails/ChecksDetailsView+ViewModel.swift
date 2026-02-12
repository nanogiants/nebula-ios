//
//  ChecksDetailsView+ViewModel.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 16.11.23.
//

import Combine
import Factory
import KMPNativeCoroutinesCombine
import shared
import SwiftUI

extension ChecksDetailsView {
    @Observable final class ViewModel {
    // MARK: - Dependencies
    @ObservationIgnored
    @Injected(\.checkRepository) private var checkRepository

    private(set) var checkRequest: CheckRequest?
    private var cancellable: AnyCancellable?

    init(id: Int) {
      self.cancellable = createPublisher(for: checkRepository.getCheckById(dbId: Int64(id)))
        .receive(on: RunLoop.main)
        .sink(receiveCompletion: { completion in
          print(completion)
        }, receiveValue: { [weak self] checkRequest in
          self?.checkRequest = checkRequest
        })
    }

    deinit {
      cancellable = nil
    }
  }
}
