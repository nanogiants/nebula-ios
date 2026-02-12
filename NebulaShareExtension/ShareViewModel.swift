//
//  ShareViewModel.swift
//  NebulaShareExtension
//
//  Created by Marvin Lee Kobert on 06.06.23.
//

import SwiftUI
import PhotosUI

class ShareViewModel: ObservableObject {
  @Published private(set) var appStatus: AppStatus = .empty
  @Published var selectedImage: UIImage?
  @Published var selectedImageIsExpanded = false
  @Published var recognizedText: String?

  func expandImage() {
    withAnimation {
      selectedImageIsExpanded.toggle()
    }
  }

  func startRecognizingText(from image: UIImage) {
    Task { @MainActor in
      appStatus = .loading
      selectedImage = image
      appStatus = .finishedLoading
    }
  }
}

extension ShareViewModel {
  enum AppStatus: Equatable {
    case empty
    case loading
    case finishedLoading
    case error(Error)
  }

  enum Error: Swift.Error, LocalizedError {
    case errorHandlingPhotoPickerItem

    var errorDescription: String {
      switch self {
      case .errorHandlingPhotoPickerItem: return "Error occured while handling selected image."
      }
    }
  }
}
