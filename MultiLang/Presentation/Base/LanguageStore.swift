//
//  LanguageStore.swift
//  MultiLang
//
//  Created by Selim Simsek on 18.11.2025.
//

import Combine

final class LanguageStore: ObservableObject {
    
    static let shared = LanguageStore()
    @Published var current: AppLanguage
    
    private init(initialLanguage: AppLanguage = .tr) {
        self.current = initialLanguage
    }
}





