//
//  ChecksHistoryView+ListSelectionPicker.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 09.11.23.
//

import SwiftUI

struct ListSelectionPicker: View {
  @Binding var selection: ListSelection
  @Namespace private var animation

  var body: some View {
    HStack(alignment: .center, spacing: 5) {
      ForEach(ListSelection.allCases, id: \.self) { selection in
        let isSelected = self.selection == selection

        Text(selection.title)
          .font(.subheadline)
          .padding(.horizontal, 12)
          .padding(.vertical, 8)
          .frame(maxWidth: .infinity, alignment: .center)
          .contentShape(.rect)
          .background {
            if isSelected {
              RoundedRectangle(cornerRadius: 16)
                .fill(isSelected ? .white : .clear)
                .matchedGeometryEffect(id: "background", in: animation)
            }
          }
          .onTapGesture {
            withAnimation {
              guard selection != self.selection else { return }
              self.selection = selection
            }
          }
      }
    }
    .padding(4)
    .frame(maxWidth: .infinity, alignment: .center)
    .background(Color(red: 0.9, green: 0.91, blue: 0.91))
    .cornerRadius(16)
  }
}

extension ListSelectionPicker {
  enum ListSelection: CaseIterable {
    case all, favorites

    var title: String {
      switch self {
      case .all:
        String(\.list_selection_picker_all)
      case .favorites:
        String(\.list_selection_picker_favourites)
      }
    }
  }
}

#Preview {
  ListSelectionPicker(selection: .constant(.all))
}
