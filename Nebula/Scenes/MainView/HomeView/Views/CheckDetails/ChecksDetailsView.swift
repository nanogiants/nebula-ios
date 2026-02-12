//
//  ChecksDetailsView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 13.11.23.
//

import Factory
import SwiftUI

struct ChecksDetailsView: View {
  // MARK: - Properties
  @State private var viewModel: ViewModel
  @Environment(\.dismiss) private var dismiss
    @ObservationIgnored
    @Injected(\.mainViewRouter) private var router

  // MARK: - Body
    var body: some View {
        Group {
            if let checkRequest = viewModel.checkRequest {
                if checkRequest.state != .done {
                    checkRequestsInProgressView
                } else {
                    checkRequestsDoneView
                }
            }
        }
        .navigationBarBackButton(color: Color(\.surfaceBackgroundColorSecondary)) {
            // TODO: Remove custom backbutton handling
            Text("Back")
                .font(.explanatoryBold)
        }
    }

  // MARK: - Init
  init(id: Int) {
    let viewModel = ViewModel(id: id)
    _viewModel = State(wrappedValue: viewModel)
  }
}

extension ChecksDetailsView {
    @ViewBuilder
    var checkRequestsInProgressView: some View {
        if let checkRequest = viewModel.checkRequest {
            VStack {
                ChecksDetailsCircleView(
                    progress: CGFloat(checkRequest.state.toProgressPercentage())
                )
                Spacer()
                ChecksDetailsBottomView()
            }
            .background(Color(\.surfaceBackgroundColorPrimary))
        }
    }

    @ViewBuilder
    var checkRequestsDoneView: some View {
        if let checkRequest = viewModel.checkRequest {
            VStack(alignment: .leading, spacing: 0) {
                ChecksDetailsHeaderView(
                    title: checkRequest.cleanedText ?? "",
                    varacityScore: checkRequest.result?.veracityScore ?? 0
                )
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        Text(\.check_details_body_view_title)
                            .font(.headline2)
                        ForEach(FakeNewsIndicator.allCases, id: \.self) { indicator in
                            IndicatorCardView(
                                title: indicator.title,
                                informationText: indicator.informationText,
                                buttonTitle: indicator.buttonTitle
                            ) {
                                router.push(.indicatorDetails(indicator, checkRequest))
                            }
                        }
                    }
                    .padding([.horizontal, .top])
                }
            }
            .background(Color(\.surfaceBackgroundColorPrimary))
        }
    }
}

#Preview {
    ChecksDetailsView(id: 1)
}
