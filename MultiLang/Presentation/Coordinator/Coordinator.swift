//
//  Coordinator.swift
//  MultiLang
//
//  Created by Selim Simsek on 24.11.2025.
//

import Foundation

@MainActor
protocol Coordinator: AnyObject {
    func pop()
    func popToRoot()
    func navigate(to url: URL)
    func navigate(to urlString: String)
}

