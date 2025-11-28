//
//  WelcomeView.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import SwiftUI

struct WelcomeViewEN: BaseView {
    @StateObject var viewModel: WelcomeViewModel

    init(viewModel: WelcomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var content: some View {
        VStack(spacing: 20) {
            Text("🇬🇧 Welcome")
                .font(.largeTitle.weight(.semibold))
                .foregroundColor(.blue)

            Text(viewModel.text)
                .font(.title3)
                .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.blue.opacity(0.1))
    }
}
