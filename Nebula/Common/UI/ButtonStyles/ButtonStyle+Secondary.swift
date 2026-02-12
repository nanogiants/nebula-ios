//
//  ButtonStyle+Secondary.swift
//  Nebula
//
//  Created by Maria Wilfling on 14.03.25.
//

import SwiftUI

enum ButtonExpansionState {
    case expanded
    case normal
    case circular
}

struct SecondaryButton: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled: Bool
    @State private var height: Double = .zero

    let expansionState: ButtonExpansionState

    func makeBody(configuration: Self.Configuration) -> some View {
        configuration.label
            .frame(maxWidth: expansionState == .expanded ? .infinity : nil)
            .padding()
            .frame(width: expansionState == .circular ? height : nil)
            .background(backgroundColor(configuration.isPressed))
            .foregroundColor(foregroundColor(configuration.isPressed))
            .font(.init(\.inter_medium, withSize: 17.0))
            .cornerRadius(cornerRadius)
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .circular)
                    .inset(by: 0.5)
                    .stroke(strokeColor(configuration.isPressed), lineWidth: 2)
            }
            .contentShape(.rect(cornerRadius: cornerRadius))
            .onGeometryChange(for: CGSize.self, of: \.size, action: setHeight)
    }
}

private extension SecondaryButton {
    var cornerRadius: Double {
        height / 2.4
    }

    func setHeight(_ size: CGSize) {
        height = size.height
    }

    func backgroundColor(_ isPressed: Bool) -> Color {
        if !isEnabled {
            .clear
        } else if isPressed {
            Color(\.buttonBackgroundColorSecondaryPressed)
        } else {
            .clear
        }
    }

    func foregroundColor(_ isPressed: Bool) -> Color {
        if !isEnabled {
            Color(\.buttonTextColorSecondaryInactive)
        } else if isPressed {
            Color(\.buttonTextColorSecondaryActive)
        } else {
            Color(\.buttonTextColorSecondaryActive)
        }
    }

    func strokeColor(_ isPressed: Bool) -> Color {
        if !isEnabled {
            Color(\.buttonBorderColorSecondaryInactive)
        } else if isPressed {
            Color(\.buttonBorderColorSecondaryPressed)
        } else {
            Color(\.buttonBorderColorSecondaryActive)
        }
    }
}

extension ButtonStyle where Self == SecondaryButton {
    static func secondaryButton(expansionState: ButtonExpansionState) -> SecondaryButton {
        SecondaryButton(expansionState: expansionState)
    }
}

#Preview("Default") {
    VStack {
        Button(action: { /* Preview */ }, label: {
            Text("Secondary Button")
        })
        .buttonStyle(.secondaryButton(expansionState: .expanded))

        Button(action: { /* Preview */ }, label: {
            Text("Secondary Button")
        })
        .buttonStyle(.secondaryButton(expansionState: .normal))

        Button(action: { /* Preview */ }, label: {
            Image(systemSymbol: .chevronLeft)
        })
        .buttonStyle(.secondaryButton(expansionState: .circular))
    }
    .padding()
    .background(Color(\.surfaceBackgroundColorPrimary))
}

#Preview("Disabled") {
    VStack {
        Button(action: { /* Preview */ }, label: {
            Text("Secondary Button")
        })
        .buttonStyle(.secondaryButton(expansionState: .expanded))

        Button(action: { /* Preview */ }, label: {
            Text("Secondary Button")
        })
        .buttonStyle(.secondaryButton(expansionState: .normal))

        Button(action: { /* Preview */ }, label: {
            Image(systemSymbol: .chevronLeft)
        })
        .buttonStyle(.secondaryButton(expansionState: .circular))
    }
    .environment(\.isEnabled, false)
    .padding()
    .background(Color(\.surfaceBackgroundColorPrimary))
}
