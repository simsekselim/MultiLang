//
//  Brochure.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import Foundation

struct Brochure: Identifiable, Hashable {
    let id: Int
    let title: [AppLanguage: String]
    let description: [AppLanguage: String]
    let category: [AppLanguage: String]
    let imageUrl: String
    let pdfUrl: String
    let publishedDate: Date
}
