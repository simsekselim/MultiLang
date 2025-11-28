//
//  RouteConfig.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import Foundation

struct TabConfig {
    let identifier: String
    let icon: String
    let index: Int

    init(identifier: String, icon: String, index: Int) {
        self.identifier = identifier
        self.icon = icon
        self.index = index
    }
}

struct RouteConfig {
    let activity: String
    let tab: TabConfig?
    let path: String
    let requiresAuth: Bool

    init(activity: String, tab: TabConfig? = nil, path: String, requiresAuth: Bool = false) {
        self.activity = activity
        self.tab = tab
        self.path = path
        self.requiresAuth = requiresAuth
    }
}
