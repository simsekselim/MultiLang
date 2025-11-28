//
//  Routable.swift
//  MultiLang
//
//  Created by Selim Simsek on 24.11.2025.
//

import SwiftUI

@MainActor
protocol Routable {
    static var routeConfig: RouteConfig { get }
    static func createRoute(from parameters: [String: String]) -> Route?
    static func extractParameters(from route: Route) -> [String: String]
    static func createView(from route: Route, coordinator: Coordinator) -> AnyView
}
