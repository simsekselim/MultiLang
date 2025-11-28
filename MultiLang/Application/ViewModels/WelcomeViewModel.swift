//
//  WelcomeViewModel.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import SwiftUI
import Foundation

class WelcomeViewModel: BaseViewModel {
    private weak var coordinator: Coordinator?
    
    init(coordinator: Coordinator?) {
        self.coordinator = coordinator
    }
    
    var text: String {
        WelcomeData.message.title[selectedLanguage] ?? ""
    }
}


extension WelcomeViewModel: Routable {
    static var routeConfig: RouteConfig {
        RouteConfig(
            activity: "ecommerce",
            tab: TabConfig(identifier: "welcome", icon: "hand.wave.fill", index: 0),
            path: "/welcome"
        )
    }

    static func createRoute(from parameters: [String: String]) -> Route? {
        return .main
    }

    static func extractParameters(from route: Route) -> [String: String] {
        return [:]
    }


    static func createView(from route: Route, coordinator: Coordinator) -> AnyView {
        let viewModel = WelcomeViewModel(coordinator: coordinator)
        
        switch LanguageStore.shared.current {
        case .tr:
            return AnyView(WelcomeViewTR(viewModel: viewModel))
        case .en:
            return AnyView(WelcomeViewEN(viewModel: viewModel))
        case .ar:
            return AnyView(WelcomViewAR(viewModel: viewModel))
        }
    }
}
