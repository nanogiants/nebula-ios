//
//  PushRouterRepresentable.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 13.05.24.
//

import Foundation

protocol PushRouterRepresentable {
    var path: [RouterDestination] { get set }

    func push(_ destination: RouterDestination)
    func push(_ destinations: [RouterDestination])
    func pop(_ count: Int)
}
