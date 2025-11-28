//
//  BrochuresView.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import SwiftUI

struct BrochuresView: BaseView {
    @ObservedObject var viewModel: BrochuresViewModel

    init(viewModel: BrochuresViewModel) {
        self.viewModel = viewModel
    }

    @ViewBuilder
    var content: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(viewModel.brochures) { brochure in
                    BrochureCard(brochure: brochure, selectedLanguage: viewModel.selectedLanguage)
                        .onTapGesture {
                            viewModel.didSelectBrochure(brochure)
                        }
                }
            }
            .padding()
        }
        .navigationTitle(viewModel.navigationTitle)
    }
}
