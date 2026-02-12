//
//  ButtonStyle+Secondary.swift
//  Nebula
//
//  Created by Maria Wilfling on 14.03.25.
//

import SwiftUI

struct PrimaryButton: ButtonStyle {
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

private extension PrimaryButton {
    var cornerRadius: Double {
        height / 2.4
    }

    func setHeight(_ size: CGSize) {
        height = size.height
    }

    func backgroundColor(_ isPressed: Bool) -> Color {
        if !isEnabled {
            Color(\.buttonBackgroundColorPrimaryInactive)
        } else if isPressed {
            Color(\.buttonBackgroundColorSecondaryPressed)
        } else {
            Color(\.buttonBackgroundColorPrimaryActive)
        }
    }

    func foregroundColor(_ isPressed: Bool) -> Color {
        if !isEnabled {
            Color(\.buttonTextColorPrimaryInactive)
        } else if isPressed {
            Color(\.buttonTextColorPrimaryActive)
        } else {
            Color(\.buttonTextColorPrimaryActive)
        }
    }

    func strokeColor(_ isPressed: Bool) -> Color {
        if !isEnabled {
            Color(\.buttonBackgroundColorPrimaryInactive)
        } else if isPressed {
            Color(\.buttonBackgroundColorPrimaryPressed)
        } else {
            Color(\.buttonBackgroundColorPrimaryActive)
        }
    }
}

extension ButtonStyle where Self == PrimaryButton {
    static func primaryButton(expansionState: ButtonExpansionState) -> PrimaryButton {
        PrimaryButton(expansionState: expansionState)
    }
}

#Preview("Default") {
    VStack {
        Button(action: { /* Preview */ }, label: {
            Text("Primary Button")
        })
        .buttonStyle(.primaryButton(expansionState: .expanded))

        Button(action: { /* Preview */ }, label: {
            Text("Primary Button")
        })
        .buttonStyle(.primaryButton(expansionState: .normal))

        Button(action: { /* Preview */ }, label: {
            Image(systemSymbol: .chevronLeft)
        })
        .buttonStyle(.primaryButton(expansionState: .circular))
    }
    .padding()
    .background(Color(\.surfaceBackgroundColorPrimary))
}

#Preview("Disabled") {
    VStack {
        Button(action: { /* Preview */ }, label: {
            Text("Primary Button")
        })
        .buttonStyle(.primaryButton(expansionState: .expanded))

        Button(action: { /* Preview */ }, label: {
            Text("Primary Button")
        })
        .buttonStyle(.primaryButton(expansionState: .normal))

        Button(action: { /* Preview */ }, label: {
            Image(systemSymbol: .chevronLeft)
        })
        .buttonStyle(.primaryButton(expansionState: .circular))
    }
    .environment(\.isEnabled, false)
    .padding()
    .background(Color(\.surfaceBackgroundColorPrimary))
}
