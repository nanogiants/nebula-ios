//
//  IndicatorDetailsView+TabViewIndicators.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 16.11.23.
//

import SwiftUI

extension IndicatorDetailsView {
  struct TabViewIndicators: View {
    @Binding var selection: Int
    let items: Int

    var body: some View {
      HStack(spacing: 27) {
        ForEach(0..<items, id: \.self) { index in
            let foregroundColor: Color = index == selection ? Color(\.textFillColorPrimary) : .gray.opacity(0.3)

          Circle()
            .frame(width: 10)
            .foregroundStyle(foregroundColor)
            .onTapGesture {
              withAnimation(.bouncy) {
                selection = index
              }
            }
        }
      }
      .padding()
    }
  }
}

#Preview {
  IndicatorDetailsView.TabViewIndicators(selection: .constant(1), items: 5)
}
