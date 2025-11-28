//
//  DIContainer.swift
//  MultiLang
//
//  Created by Selim Simsek on 24.11.2025.
//

import Foundation

class DIContainer {
    private(set) var coordinator: (any Coordinator)?

    func setCoordinator(_ coordinator: any Coordinator) {
        self.coordinator = coordinator
    }

    static let shared = DIContainer()

    private init() {}
}

extension DIContainer {
    static var mock: DIContainer {
        let container = DIContainer()
        return container
    }
}
