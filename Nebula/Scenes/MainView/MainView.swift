//
//  MainTabView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 12.09.23.
//

import Factory
import shared
import SwiftUI

struct MainView: View {
    @State var router = Container.shared.mainViewRouter.resolve()

    var body: some View {
        NavigationStack(path: $router.path) {
            HomeView()
                .navigationDestination(
                    for: Router.Destination.self,
                    destination: \.view
                )
        }
        .sheet(item: $router.sheetItem, content: \.view)
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}
