//
//  ShareView.swift
//  NebulaShareExtension
//
//  Created by Marvin Lee Kobert on 06.06.23.
//

import SFSafeSymbols
import SwiftUI

struct ShareView: View {
  @StateObject private var viewModel = ShareViewModel()
  @Namespace var animation

  let image: UIImage
  let dismissAction: () -> Void

  var body: some View {
    NavigationStack {
      ZStack {
        if viewModel.appStatus == .loading {
          ProgressView()
        }

        if viewModel.appStatus == .finishedLoading {
          recognizedTextScrollView
        }

        if case .error(let error) = viewModel.appStatus {
          Text(error.localizedDescription)
        }
      }
      .frame(maxHeight: .infinity)
      .navigationTitle("NEBULA")
      .toolbar {
        dismissButton
      }
      .onAppear {
        viewModel.startRecognizingText(from: image)
      }
      .animation(.default, value: viewModel.appStatus)
    }
  }
}

extension ShareView {
  private var dismissButton: some View {
    Button(action: dismissAction) {
      Image(systemSymbol: .xmark)
    }
  }

  private var expandImageButton: some View {
    Button(action: viewModel.expandImage) {
      Image(
        systemSymbol: viewModel.selectedImageIsExpanded
        ? .arrowDownRightAndArrowUpLeft
        : .arrowUpLeftAndArrowDownRight
      ).rotationEffect(.init(degrees: viewModel.selectedImageIsExpanded ? 0 : 180))
    }
  }

  private var recognizedTextScrollView: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: Constants.defaultSpacing) {
        if let selectedImage = viewModel.selectedImage {
          imageView(for: selectedImage)
        }

        Spacer(minLength: 20)

        if let recognizedText = viewModel.recognizedText {
          Text("RecognizedHeaderPlaceholder")
            .font(.system(.title2, weight: .semibold))
          Text(recognizedText)
            .foregroundColor(.secondary)
        }
      }
      .padding(.horizontal)
    }
  }

  private func imageView(for image: UIImage) -> some View {
    Image(uiImage: image)
      .resizable()
      .aspectRatio(contentMode: viewModel.selectedImageIsExpanded ? .fit : .fill)
      .frame(maxWidth: .infinity)
      .frame(height: viewModel.selectedImageIsExpanded ? nil : 150)
      .clipped()
      .cornerRadius(Constants.cornerRadius)
      .overlay(alignment: .topTrailing) { expandImageButton }
  }
}
