//
//  MainScreen.swift
//  MultiLang
//
//  Created by Selim Simsek on 17.11.2025.
//

import SwiftUI

struct MainView: BaseView {
    @StateObject var viewModel: MainViewModel
    @EnvironmentObject private var languageStore: LanguageStore

    init(viewModel: MainViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var content: some View {
        List(viewModel.products) { product in
            VStack(alignment: .leading) {
                Text(viewModel.name(for: product))
                    .font(.headline)
                Text(viewModel.category(for: product))
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .onTapGesture {
                viewModel.onProductClicked(product: product)
            }
        }
        .navigationTitle(AppStrings.productsTitle(languageStore.current))
    }
}
