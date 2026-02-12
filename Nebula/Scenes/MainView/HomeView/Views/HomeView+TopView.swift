//
//  HomeView+TopView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 09.11.23.
//

import PhotosUI
import SwiftUI

extension HomeView {
  struct TopView: View {
    let didChoosePhoto: (PhotosPickerItem?) -> Void
    @State private var photosPickerItem: PhotosPickerItem?

    var body: some View {
      VStack {
        VStack {
          Button(action: {}, label: {
            Image(systemSymbol: .gear)
                  .font(.headline1)
              .padding(.trailing)
              .foregroundStyle(Color(\.textFillColorBrand))
          })
        }
        .frame(maxWidth: .infinity, alignment: .trailing)

        VStack(alignment: .leading, spacing: 20) {
          Image(\.logo_nebula)

          Text(\.home_check_first_text)
            .font(.headline1Bold)
            .foregroundStyle(Color(\.textFillColorPrimary))

          PhotosPicker(selection: $photosPickerItem) {
            HStack {
              Image(systemSymbol: .arrowUp)
              Text(\.home_action_upload_screenshot)
            }
            .fixedSize(horizontal: false, vertical: true)
            .onChange(of: photosPickerItem) { _, item in
              didChoosePhoto(item)
              photosPickerItem = nil
            }
          }
          .buttonStyle(.secondaryButton(expansionState: .expanded))
        }
        .padding(.horizontal, 25)
        .padding(.bottom, 35)
        .frame(maxWidth: .infinity, alignment: .top)
      }
      .background {
        LinearGradient(
          stops: [
            Gradient.Stop(color: Color(red: 0.04, green: 0.37, blue: 0.8), location: 0.00),
            Gradient.Stop(color: Color(red: 0.04, green: 0.37, blue: 0.8).opacity(0.5), location: 1.00)
          ],
          startPoint: UnitPoint(x: 0.5, y: 0.05),
          endPoint: UnitPoint(x: 0.75, y: 1.37)
        )
        .clipShape(.rect(bottomLeadingRadius: 25, bottomTrailingRadius: 25))
        .ignoresSafeArea()
        .shadow(color: Color(red: 0.08, green: 0.35, blue: 0.69).opacity(0.25), radius: 12.5, x: 10, y: 10)
      }
    }
  }
}

#Preview {
  VStack {
    HomeView.TopView(didChoosePhoto: { _ in })
    Spacer()
  }
}
