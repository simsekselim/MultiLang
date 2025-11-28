//
//  MultiLangApp.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

import SwiftUI

@main
struct MultiLangApp: App {
    @StateObject private var coordinator: AppCoordinator
    @StateObject private var languageStore: LanguageStore
    
    init() {
        let container = DIContainer.shared
        let coordinator = AppCoordinator(container: container)
        container.setCoordinator(coordinator)
        
        _coordinator = StateObject(wrappedValue: coordinator)
        _languageStore = StateObject(wrappedValue: LanguageStore.shared)
    }
    
    var body: some Scene {
        WindowGroup {
            TabBarView(coordinator: coordinator)
                .environmentObject(languageStore)
                .onOpenURL { url in
                    coordinator.navigate(to: url)
                }
        }
    }
}
