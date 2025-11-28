//
//  Welcome.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

struct Welcome: Identifiable, Hashable {
    let id: Int
    let title: [AppLanguage: String]
}
