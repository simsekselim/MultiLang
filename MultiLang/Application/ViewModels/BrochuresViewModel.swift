//
//  BrochuresViewModel 2.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//


import Foundation
import Combine
import SwiftUI

final class BrochuresViewModel: BaseViewModel {
    @Published var brochures: [Brochure] = []

    private weak var coordinator: Coordinator?

    init(coordinator: Coordinator?) {
        self.coordinator = coordinator
        super.init()
        loadBrochures()
    }

    var navigationTitle: String {
        AppStrings.brochuresTitle(selectedLanguage)
    }
    
    func loadBrochures() {
        brochures = BrochureData.brochures
    }

    func didSelectBrochure(_ brochure: Brochure) {
        coordinator?.navigate(
            to: "https://multilang.com/brochures/\(brochure.id)"
        )
    }
}

extension BrochuresViewModel: Routable {
    static var routeConfig: RouteConfig {
        RouteConfig(
            activity: "brochure",
            tab: TabConfig(identifier: "brochures", icon: "cart.fill", index: 1),
            path: "/brochures"
        )
    }

    static func createRoute(from parameters: [String: String]) -> Route? {
        return .brochures
    }

    static func extractParameters(from route: Route) -> [String: String] {
        return [:]
    }


    static func createView(from route: Route, coordinator: Coordinator) -> AnyView {
        let viewModel = BrochuresViewModel(coordinator: coordinator)
        return AnyView(BrochuresView(viewModel: viewModel))
    }
}
