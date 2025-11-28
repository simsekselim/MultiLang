//
//  DetailScreen.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

import SwiftUI

struct ProductDetailView: BaseView {
    @StateObject var viewModel: ProductDetailViewModel
    @EnvironmentObject private var languageStore: LanguageStore
    var showsLanguagePicker: Bool { true }

    init(viewModel: ProductDetailViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var content: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(viewModel.productName)
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text(viewModel.category)
                .font(.title3)
                .foregroundColor(.blue)
            
            Divider()
            
            Text(viewModel.description)
                .font(.body)
            
            Spacer()
            
            Button(AppStrings.productsTitle(viewModel.selectedLanguage)) {
                viewModel.close()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle(AppStrings.detailsTitle(languageStore.current))
    }
}
