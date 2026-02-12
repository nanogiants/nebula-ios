//
//  HomeView+ChecksListView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 09.11.23.
//

import Factory
import shared
import SwiftUI

struct ChecksListView: View {
    @Injected(\.mainViewRouter) private var router
    let checkRequests: [CheckRequest]
    let toggleFavorite: (CheckRequest) -> Void

    var body: some View {
        ScrollView {
            LazyVStack(spacing: Constants.defaultSpacing) {
                ChecksListHeaderView()

                ForEach(checkRequests, id: \.self) { checkRequest in
                    ChecksListRowView(checkRequest: checkRequest, toggleFavorite: toggleFavorite)
                        .onTapGesture {
                            router.push(.checkDetails(dbId: Int(checkRequest.dbId)))
                        }
                }

                Button(action: {
                    router.push(.history)
                }, label: {
                    HStack {
                        Text(\.home_checks_list_view_action_show_history)
                        Image(systemSymbol: .arrowRight)
                    }
                })
                .buttonStyle(.primaryButton(expansionState: .expanded))
            }
            .padding(25)
        }
    }
}

#Preview {
    ChecksListView(checkRequests: [], toggleFavorite: { _ in })
}
