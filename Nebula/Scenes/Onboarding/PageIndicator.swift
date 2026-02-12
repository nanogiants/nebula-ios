//
//  SwiftUIView.swift
//  Nebula
//
//  Created by Maria Wilfling on 07.03.25.
//

import SwiftUI

extension PageIndicator {
    struct PageIndicatorConfiguration {
        let unselectedSize: CGSize
        let unselectedColor: Color
        let selectedSize: CGSize
        let selectedColor: Color
        let spacing: CGFloat
    }
}

struct PageIndicator: View {
    @Binding private var currentPage: Int
    private let pageCount: Int
    private let config: PageIndicatorConfiguration

    var body: some View {
        HStack(spacing: config.spacing) {
            ForEach(0...(pageCount - 1), id: \.self) {
                RoundedRectangle(cornerRadius: (frame(selected: $0 == currentPage).width / 2))
                    .frame(width: frame(selected: $0 == currentPage).width, height: frame(selected: $0 == currentPage).height)
                    .foregroundColor(($0 == currentPage) ? config.selectedColor : config.unselectedColor)
                    .transition(.slide)
            }
        }
    }

    init(
        pageCount: Int,
        currentPage: Binding<Int>,
        configuration: PageIndicatorConfiguration = .init(
            unselectedSize: .init(width: 10, height: 10),
            unselectedColor: Color(\.progressbarIndicatorColorInactive),
            selectedSize: .init(width: 20, height: 10),
            selectedColor: Color(\.progressbarIndicatorColorActive),
            spacing: 8
        )
    ) {
        self.pageCount = pageCount
        self._currentPage = currentPage
        self.config = configuration
    }

    func frame(selected: Bool) -> CGSize {
        if selected {
            CGSize(width: config.selectedSize.width, height: config.selectedSize.height)
        } else {
            CGSize(width: config.unselectedSize.width, height: config.unselectedSize.height)
        }
    }
}

#Preview {
    struct PageIndicatorPreview: View {
        @State private var currentPage = 0
        let pageCount = 4

        var body: some View {
            VStack {
                HStack {
                    Button("Previous") {
                        currentPage -= 1
                    }

                    Button("Next") {
                        currentPage += 1
                    }
                }
                PageIndicator(pageCount: pageCount, currentPage: $currentPage)
            }
        }
    }

    return PageIndicatorPreview()
}
