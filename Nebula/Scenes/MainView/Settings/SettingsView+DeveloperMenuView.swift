//
//  DeveloperMenuView.swift
//  Nebula
//
//  Created by Marvin Lee Kobert on 24.08.23.
//

import SwiftUI

#if DEBUG || STAGING
extension SettingsView {
  struct DeveloperMenuView: View {
    @AppStorage(.kHasSeenOnboarding, store: .shared) private var hasSeenOnboarding = false

    private var showOnboardingBinding: Binding<Bool> {
      Binding<Bool>(
        get: { !hasSeenOnboarding },
        set: { hasSeenOnboarding = !$0 }
      )
    }

    var body: some View {
      NavigationStack {
        Form {
          Section {
            NavigationLink("ChatGPT Prompt", destination: PromptView.init)
          }

          Section {
            showOnboardingToggle
          }
        }
        .navigationTitle("Developer Menu")
      }
    }

    private var showOnboardingToggle: some View {
      Toggle(isOn: showOnboardingBinding) {
        Text("Show Onboarding On Next Start)")
      }
    }
  }
}

// currently handeled in shared - maybe reuse later
private struct PromptView: View {
  @Environment(\.dismiss) private var dismiss

  @State private var internalPrompt = ""

  var body: some View {
    VStack(alignment: .leading) {
      VStack(alignment: .leading) {
        Text("Prompt for extracting MetaData:")
        TextEditor(text: $internalPrompt)
          .scrollContentBackground(.hidden)
          .padding(5)
          .background {
            RoundedRectangle(cornerRadius: 12)
              .fill(.ultraThinMaterial)
          }
      }
      .padding()

      HStack {
        Button("Save", action: {})
        Button("Cancel", role: .destructive, action: dismiss.callAsFunction)
      }
      .buttonStyle(.borderedProminent)
      .frame(maxWidth: .infinity, alignment: .trailing)
      .padding([.horizontal, .bottom])
    }
    .navigationTitle("ChatGPT Prompt")
  }
}

struct DeveloperMenuView_Previews: PreviewProvider {
    static var previews: some View {
      PromptView()
    }
}
#endif
