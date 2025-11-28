//
//  WelcomeViewTR.swift
//  MultiLang
//
//  Created by selim on 28.11.2025.
//

import SwiftUI

struct WelcomeViewTR: BaseView {
    @StateObject var viewModel: WelcomeViewModel

    init(viewModel: WelcomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var content: some View {
        VStack {
            Text("🇹🇷 Hoş Geldin")
                .font(.largeTitle.bold())
                .foregroundColor(.red)

            Text(viewModel.text)
                .font(.title2)
                .foregroundColor(.black)
                .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.yellow.opacity(0.2))
    }
}
