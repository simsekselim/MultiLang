//
//  WelcomeContentRegistry.swift
//  MultiLang
//
//  Registry for language-specific welcome content views
//

import SwiftUI

class WelcomeContentRegistry {
    /// Registry storing view factories for each language
    static var registry: [AppLanguage: (String) -> AnyView] = [:]

    /// Force registration of all content types
    private static let _initialized: Void = {
        WelcomeContentEN.register()
        WelcomeContentTR.register()
        WelcomeContentAR.register()
    }()

    /// Register a view factory for a specific language
    @discardableResult
    static func register(_ language: AppLanguage, factory: @escaping (String) -> AnyView) -> Bool {
        registry[language] = factory
        return true
    }

    /// Creates the appropriate content view for the given language
    private static func content(for language: AppLanguage, text: String) -> AnyView {
        _ = _initialized  // Trigger registration before lookup
        return registry[language]?(text) ?? AnyView(Text("No content for \(language.rawValue)"))
    }

    /// Main view that conforms to BaseView
    struct View: BaseView {
        @StateObject var viewModel: WelcomeViewModel

        init(viewModel: WelcomeViewModel) {
            _viewModel = StateObject(wrappedValue: viewModel)
        }

        var content: some SwiftUI.View {
            WelcomeContentRegistry.content(
                for: viewModel.selectedLanguage,
                text: viewModel.text
            )
        }
    }
}
