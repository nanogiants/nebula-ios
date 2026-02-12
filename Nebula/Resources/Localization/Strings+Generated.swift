// swiftlint:disable all
// Generated using SwiftGen — https://github.com/SwiftGen/SwiftGen

import Foundation

// swiftlint:disable superfluous_disable_command file_length implicit_return prefer_self_in_static_references

// MARK: - Strings

// swiftlint:disable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:disable nesting type_body_length type_name vertical_whitespace_opening_braces
// TODO: Remove, when preview items are removed
internal enum L10nOld {
  internal enum FakeNewsIndicator {
    internal enum Content {
      /// View Details
      internal static let buttonTitle = L10nOld.tr("Localizable", "fakeNewsIndicator.content.buttonTitle", fallback: "View Details")
      /// The article's content and theme lack credibility or contain misleading information. Verify for accurate details.
      internal static let informationText = L10nOld.tr("Localizable", "fakeNewsIndicator.content.informationText", fallback: "The article's content and theme lack credibility or contain misleading information. Verify for accurate details.")
      /// Content and Theme
      internal static let title = L10nOld.tr("Localizable", "fakeNewsIndicator.content.title", fallback: "Content and Theme")
    }
    internal enum Emoji {
      /// View Details
      internal static let buttonTitle = L10nOld.tr("Localizable", "fakeNewsIndicator.emoji.buttonTitle", fallback: "View Details")
      /// The article relies heavily on emojis, which may indicate a lack of serious content. Evaluate further for accurate information.
      internal static let informationText = L10nOld.tr("Localizable", "fakeNewsIndicator.emoji.informationText", fallback: "The article relies heavily on emojis, which may indicate a lack of serious content. Evaluate further for accurate information.")
      /// Excessive Use of Emojis
      internal static let title = L10nOld.tr("Localizable", "fakeNewsIndicator.emoji.title", fallback: "Excessive Use of Emojis")
    }
    internal enum Layout {
      /// View Details
      internal static let buttonTitle = L10nOld.tr("Localizable", "fakeNewsIndicator.layout.buttonTitle", fallback: "View Details")
      /// The use of colors, capitalization, or emojis is intended to attract attention. It appears unprofessional.
      internal static let informationText = L10nOld.tr("Localizable", "fakeNewsIndicator.layout.informationText", fallback: "The use of colors, capitalization, or emojis is intended to attract attention. It appears unprofessional.")
      /// Attention-Grabbing Layout
      internal static let title = L10nOld.tr("Localizable", "fakeNewsIndicator.layout.title", fallback: "Attention-Grabbing Layout")
    }
  }
}
// swiftlint:enable explicit_type_interface function_parameter_count identifier_name line_length
// swiftlint:enable nesting type_body_length type_name vertical_whitespace_opening_braces

// MARK: - Implementation Details

extension L10nOld {
  private static func tr(_ table: String, _ key: String, _ args: CVarArg..., fallback value: String) -> String {
    let format = BundleToken.bundle.localizedString(forKey: key, value: value, table: table)
    return String(format: format, locale: Locale.current, arguments: args)
  }
}

// swiftlint:disable convenience_type
private final class BundleToken {
  static let bundle: Bundle = {
    #if SWIFT_PACKAGE
    return Bundle.module
    #else
    return Bundle(for: BundleToken.self)
    #endif
  }()
}
// swiftlint:enable convenience_type
