//
//  PresentationRouterRepresentable.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 13.05.24.
//

import Foundation

protocol PresentationRouterRepresentable {
    var sheetItem: PresentationDestination? { get set }

    func present(_ destination: PresentationDestination)
}
