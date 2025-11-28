//
//  Product.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

struct Product: Identifiable, Hashable {
    let id: Int
    let name: [AppLanguage: String]
    let category: [AppLanguage: String]
    let description: [AppLanguage: String]
}
