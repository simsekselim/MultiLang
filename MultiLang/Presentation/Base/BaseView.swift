//
//  BaseView.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

import SwiftUI

protocol BaseView: View {
    associatedtype ViewModelType: BaseViewModel
    associatedtype Content: View

    var viewModel: ViewModelType { get }
    @ViewBuilder var content: Content { get }
    var showsLanguagePicker: Bool { get }
}

extension BaseView {
    var showsLanguagePicker: Bool { true }
    
    @ViewBuilder
    var body: some View {
        VStack(spacing: 0) {
            if showsLanguagePicker {
                languagePicker
            }
            
            content
                .id(viewModel.selectedLanguage)
        }
        .onAppear { viewModel.onAppear() }
        .onDisappear { viewModel.onDisappear() }
    }
    
    private var languagePicker: some View {
        Picker(viewModel.languageLabel, selection: languageBinding) {
            ForEach(viewModel.availableLanguages, id: \.self) { lang in
                Text(lang.rawValue).tag(lang)
            }
        }
        .pickerStyle(.segmented)
        .padding()
    }
    
    private var languageBinding: Binding<AppLanguage> {
        Binding(
            get: { viewModel.selectedLanguage },
            set: { viewModel.selectLanguage($0) }
        )
    }
}
