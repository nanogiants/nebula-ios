//
//  ShareViewController.swift
//  ShareExtension
//
//  Created by Marvin Lee Kobert on 06.06.23.
//

import MobileCoreServices
import UIKit
import SFSafeSymbols
import SwiftUI

class ShareViewController: UIViewController {
  private let container = UIView()

  override func viewDidLoad() {
    super.viewDidLoad()
    setupContainerView()
    handleSharedItem()
  }

  // add this function to UIShareViewController
  func close() {
    extensionContext?.completeRequest(returningItems: [], completionHandler: nil)
  }

  private func handleSharedItem() {
    let typeIdentifier: String = "public.image"
    // this gets the incoming information from the share sheet
    guard let item = extensionContext?.inputItems.first as? NSExtensionItem,
          let firstItem = item.attachments?.first(where: { $0.hasItemConformingToTypeIdentifier(typeIdentifier) }) else { return }
    firstItem.loadItem(forTypeIdentifier: typeIdentifier) { [weak self] image, _ in
      guard let url = image as? URL,
            let data = try? Data(contentsOf: url),
            let image = UIImage(data: data) else { return }
      self?.startRootView(with: image)
    }
  }

  private func startRootView(with image: UIImage) {
    DispatchQueue.main.async { [weak self] in
      guard let self else { return }

      let rootView = ShareView(image: image, dismissAction: self.close)
      let childView = UIHostingController(rootView: rootView)
      self.addChild(childView)
      childView.view.frame = self.container.bounds
      self.container.addSubview(childView.view)
      childView.didMove(toParent: self)
    }
  }

  private func setupContainerView() {
    view.addSubview(container)
    container.translatesAutoresizingMaskIntoConstraints = false
    NSLayoutConstraint.activate([
      container.leadingAnchor.constraint(equalTo: view.leadingAnchor),
      container.trailingAnchor.constraint(equalTo: view.trailingAnchor),
      container.topAnchor.constraint(equalTo: view.topAnchor),
      container.bottomAnchor.constraint(equalTo: view.bottomAnchor)
    ])
  }
}
