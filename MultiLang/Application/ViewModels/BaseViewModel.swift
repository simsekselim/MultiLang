//
//  BaseViewModel.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

import SwiftUI
import Combine

class BaseViewModel: ObservableObject {
    @Published var selectedLanguage: AppLanguage
    
    private var cancellables = Set<AnyCancellable>()
    
    var availableLanguages: [AppLanguage] {
        AppLanguage.allCases
    }
    
    var languageLabel: String {
        AppStrings.languageLabel(selectedLanguage)
    }
    
    init(initialLanguage: AppLanguage = .tr) {
        self.selectedLanguage = initialLanguage
        
        LanguageStore.shared.$current
            .receive(on: RunLoop.main)
            .sink { [weak self] newLanguage in
                self?.selectedLanguage = newLanguage
            }
            .store(in: &cancellables)
    }
    
    func selectLanguage(_ language: AppLanguage) {
        guard selectedLanguage != language else { return }
        LanguageStore.shared.current = language
    }
    
    @MainActor func onAppear() {}
    @MainActor func onDisappear() {}
}
