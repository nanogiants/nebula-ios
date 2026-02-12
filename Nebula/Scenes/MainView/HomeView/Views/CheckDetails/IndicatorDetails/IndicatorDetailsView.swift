//
//  IndicatorDetailsView.swift
//  Nebula
//
//  Created by Batuhan Kabaktepe on 16.11.23.
//

import SFSafeSymbols
import SwiftUI

struct IndicatorDetailsView: View {
  let indicator: FakeNewsIndicator
  let allIndicators = FakeNewsIndicator.allCases
  private let mockTitle = "Ronaldo will Krankenhaus bauen"

  @State private var selection: Int = 0

  var body: some View {
    VStack {
      headerText
      indicatorTabView
    }
    .onAppear {
      self.selection = allIndicators.firstIndex(of: indicator) ?? 0
    }
    .background(Color(\.surfaceBackgroundColorPrimary))
    .navigationBarBackButton(color: Color(\.iconFillColorNeutral)) {
      // TODO: Remove custom backbutton handling
      Text("Back")
            .font(.headline2Bold)
    }
  }
}

// MARK: - Subviews
extension IndicatorDetailsView {
  private var headerText: some View {
    Text(mockTitle)
      .font(.headline1Bold)
      .fixedSize(horizontal: false, vertical: true)
      .foregroundStyle(Color(\.textFillColorPrimary))
      .padding(.horizontal, 25)
      .frame(maxWidth: .infinity, alignment: .leading)
      .background(
        gradient
          .shadow(color: Color(red: 0.08, green: 0.35, blue: 0.69).opacity(0.25), radius: 12.5, x: 10, y: 10)
          .padding(.bottom, -200)
      )
  }

  private var indicatorTabView: some View {
    VStack(spacing: 0) {
      TabView(selection: $selection) {
        ForEach(allIndicators.indices, id: \.self) { index in
          CardView(indicator: allIndicators[index])
            .tag(index)
        }
      }
      .tabViewStyle(.page(indexDisplayMode: .never))

      TabViewIndicators(selection: $selection, items: allIndicators.count)
        .background(Color.clear)
        .padding(.bottom, 40)
    }
  }

  private var gradient: some View {
    LinearGradient(
      colors: [Color(\.generalFillGradientBrandFirst), Color(\.generalFillGradientBrandSecond)],
      startPoint: .top,
      endPoint: .bottom
    )
    .clipShape(.rect(cornerRadii: .init(bottomLeading: 37, bottomTrailing: 37)))
    .ignoresSafeArea(.all, edges: .top)
  }
}

#Preview {
  NavigationStack {
    IndicatorDetailsView(indicator: .layout)
  }
}
