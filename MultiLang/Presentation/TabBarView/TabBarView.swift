//
//  TabbarView.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import SwiftUI

struct TabBarView: View {
    @ObservedObject var coordinator: AppCoordinator
    @EnvironmentObject var languageStore: LanguageStore
    
    var body: some View {
        TabView(selection: $coordinator.currentTab) {
            ForEach(Tab.tabs(for: coordinator.currentActivity), id: \.self) { tab in
                NavigationStack(path: coordinator.binding(for: tab)) {
                    coordinator.build(route: tab.rootRoute)
                        .navigationDestination(for: Route.self) { route in
                            coordinator.build(route: route)
                        }
                        .toolbar {
                            ToolbarItem(placement: .navigationBarTrailing) {
                                ActivitySwitcherView(coordinator: coordinator)
                            }
                        }
                }
                .tabItem {
                    Label(tab.title, systemImage: tab.icon)
                }
                .tag(tab)
            }
        }
        .environment(
            \.layoutDirection,
            languageStore.current.isRTL ? .rightToLeft : .leftToRight
        )
    }
}
