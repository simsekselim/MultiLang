//
//  DetailScreenViewModel.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

import SwiftUI

final class ProductDetailViewModel: BaseViewModel {
    let product: Product
    private weak var coordinator: Coordinator?

    init(product: Product, coordinator: Coordinator?) {
        self.product = product
        self.coordinator = coordinator
    }
    
    var navigationTitle: String {
        AppStrings.detailsTitle(selectedLanguage)
    }
    
    var productName: String {
        product.name[selectedLanguage] ?? ""
    }
    
    var category: String {
        product.category[selectedLanguage] ?? ""
    }
    
    var description: String {
        product.description[selectedLanguage] ?? ""
    }
    
    func close() {
        coordinator?.pop()
    }
}

extension ProductDetailViewModel: Routable {
    static var routeConfig: RouteConfig {
        RouteConfig(
            activity: "ecommerce",
            tab: TabConfig(identifier: "main", icon: "house.fill", index: 1),
            path: "/products/:id"
        )
    }

    static func createRoute(from parameters: [String: String]) -> Route? {
        guard let idParam = parameters["id"], let productId = Int(idParam) else {
            return nil
        }
        let product = ProductData.products.first { $0.id == productId }
        return .productDetail(product!)
    }

    static func extractParameters(from route: Route) -> [String: String] {
        if case .productDetail(let product) = route {
            return ["id": "\(product.id)"]
        }
        return [:]
    }


    static func createView(from route: Route, coordinator: Coordinator) -> AnyView {
        if case .productDetail(let product) = route {
            let viewModel = ProductDetailViewModel(product: product, coordinator: coordinator)
            return AnyView(ProductDetailView(viewModel: viewModel))
        } else {
            return AnyView(Text("Invalid route for ProductDetail").foregroundColor(.red))
        }
    }
}
