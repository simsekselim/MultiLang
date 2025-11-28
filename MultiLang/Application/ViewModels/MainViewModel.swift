//
//  MainScreenViewModel.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

import Combine
import SwiftUI

final class MainViewModel: BaseViewModel {
    
    @Published private(set) var products: [Product] = ProductData.products
    private weak var coordinator: Coordinator?
    
    init(coordinator: Coordinator?) {
        self.coordinator = coordinator
    }
    
    var navigationTitle: String {
        AppStrings.productsTitle(selectedLanguage)
    }

    func name(for product: Product) -> String {
        product.name[selectedLanguage] ?? "--"
    }

    func category(for product: Product) -> String {
        product.category[selectedLanguage] ?? "--"
    }

    func onProductClicked(product: Product) {
        coordinator?.navigate(to: "https://multilang.com/products/\(product.id)")
    }
}

extension MainViewModel: Routable {
    static var routeConfig: RouteConfig {
        RouteConfig(
            activity: "ecommerce",
            tab: TabConfig(identifier: "main", icon: "house.fill", index: 1),
            path: "/home"
        )
    }

    static func createRoute(from parameters: [String: String]) -> Route? {
        return .main
    }

    static func extractParameters(from route: Route) -> [String: String] {
        return [:]
    }


    static func createView(from route: Route, coordinator: Coordinator) -> AnyView {
        let viewModel = MainViewModel(coordinator: coordinator)
        return AnyView(MainView(viewModel: viewModel))
    }
}
