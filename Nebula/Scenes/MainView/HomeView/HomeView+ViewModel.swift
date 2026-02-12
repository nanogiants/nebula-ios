//
//  HomeView+ViewModel.swift
//  Nebula
//
//  Created by Batuhan Kabaktepe on 25.05.23.
//

import Combine
import Factory
import KMPNativeCoroutinesCombine
import KMPNativeCoroutinesAsync
import PhotosUI
import Sentry
import SwiftUI
import shared

extension HomeView {
    @Observable class ViewModel {
        // MARK: - Dependencies
        @ObservationIgnored
        @Injected(\.mainViewRouter) private var router
        @ObservationIgnored
        @Injected(\.checkRepository) private var checkRepository
        @ObservationIgnored
        @Injected(\.checkPipeline) private var checkPipeline

        // MARK: - Properties
        var photoPickerItem: PhotosPickerItem?
        var checkRequests: [CheckRequest] = []

        var error: ViewModel.Error?
        var errorAlertItem: NEBAlertItem?

        private var cancellables = Set<AnyCancellable>()
        private var newCheckPublisher: AnyCancellable?

        // MARK: - Init
        init() {
            createPublisher(for: checkRepository.getChecks())
                .receive(on: RunLoop.main)
                .sink { _ in
                } receiveValue: { [weak self] checkList in
                    self?.checkRequests = checkList.reversed()
                }
                .store(in: &cancellables)
        }

        // MARK: - Methods
        func handlePhotoPickerItem(_ photoPickerItem: PhotosPickerItem?) {
            guard photoPickerItem != nil else { return }

            Task { @MainActor in
                do {
                    if let data = try await photoPickerItem?.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        startCheck(with: image)
                    }
                } catch {
                    SentrySDK.capture(error: error)
                }
            }
        }

        func toggleFavoriteStatus(_ checkRequest: CheckRequest) {
            Task {
                _ = try? await asyncFunction(
                    for: checkRepository.setCheckRequestFavoriteStatus(
                        dbId: checkRequest.dbId,
                        isFavorite: !checkRequest.isFavorite
                    )
                )
            }
        }

        func handleError(_ error: Error?) {
            self.error = error
            self.errorAlertItem = NEBAlertItem(title: "A", isPresented: .constant(true), actions: {}, message: {})
        }

        // MARK: - Private Methods
        private func startCheck(with image: UIImage) {
            let recognizer = TextRecognizer(image: image, recognitionLevel: 0)

            self.newCheckPublisher = createPublisher(for: checkPipeline.startNewCheck(textRecognizer: recognizer))
                .receive(on: RunLoop.main)
                .sink { error in
                    print(error)
                } receiveValue: { [weak self] id in
                    guard let self else { return }
                    if self.router.path.isEmpty {
                        router.push(.checkDetails(dbId: id.intValue))
                    }
                }
        }
    }
}

extension HomeView.ViewModel {
    enum Error: Swift.Error, LocalizedError {
        case errorHandlingPhotoPickerItem

        var errorDescription: String {
            switch self {
            case .errorHandlingPhotoPickerItem: return "Error occured while handling selected image."
            }
        }
    }
}
