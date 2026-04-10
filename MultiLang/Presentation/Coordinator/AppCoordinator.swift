//
//  AppCoordinator.swift
//  MultiLang
//
//  Created by Selim Simsek on 24.11.2025.
//

import SwiftUI
import Combine

@MainActor
class AppCoordinator: ObservableObject, Coordinator {
    @Published var currentActivity: Activity = .ecommerce
    @Published var currentTab: Tab = .welcome
    @Published private(set) var paths: [Tab: NavigationPath] = [:]
    private var cancellables = Set<AnyCancellable>()

    private let container: DIContainer
    private let urlRouter = URLRouter()

    init(container: DIContainer) {
        self.container = container
        Tab.allCases.forEach { tab in
            paths[tab] = NavigationPath()
        }
        LanguageStore.shared.$current
            .sink { [weak self] _ in
                self?.refreshCurrentRoute()
            }
            .store(in: &cancellables)
    }

    private func navigate(to route: Route) {
        paths[currentTab]?.append(route)
    }

    func pop() {
        guard var path = paths[currentTab], !path.isEmpty else { return }
        path.removeLast()
        paths[currentTab] = path
    }

    func popToRoot() {
        paths[currentTab] = NavigationPath()
    }

    func switchActivity(to activity: Activity) {
        currentActivity = activity
        currentTab = activity.defaultTab
    }
    
    @MainActor
    private func refreshCurrentRoute() {
        guard var path = paths[currentTab], !path.isEmpty else { return }
        let removed = path.removeLast()
        guard let route = removed as? Route else {
            print("⚠️ Not a Route:", removed)
            return
        }

        path.append(route)
        paths[currentTab] = path
    }


    func navigate(to url: URL) {
        guard let (activity, tab, route) = urlRouter.route(from: url) else {
            print("⚠️ Could not parse URL: \(url)")
            return
        }

        if activity != currentActivity {
            currentActivity = activity
        }

        if let tab = tab, tab.activity == currentActivity {
            currentTab = tab
        }

        // Avoid pushing the tab's root route onto its own stack.
        if route == currentTab.rootRoute {
            return
        }

        navigate(to: route)
    }

    func navigate(to urlString: String) {
        guard let url = URL(string: urlString) else {
            print("⚠️ Invalid URL string: \(urlString)")
            return
        }
        navigate(to: url)
    }

    func binding(for tab: Tab) -> Binding<NavigationPath> {
        Binding(
            get: { self.paths[tab] ?? NavigationPath() },
            set: { self.paths[tab] = $0 }
        )
    }

    @MainActor
    func build(route: Route) -> AnyView {
        if let viewModelType = routableTypeMap[route.identifier] {
            return viewModelType.createView(from: route, coordinator: self)
        }

        return AnyView(Text("No ViewModel found for route: \(route.identifier)").foregroundColor(.red))
    }
}
