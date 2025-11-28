//
//  WelcomViewAR.swift
//  MultiLang
//
//  Created by selim on 28.11.2025.
//

import SwiftUI

struct WelcomViewAR: BaseView {
    @StateObject var viewModel: WelcomeViewModel

    init(viewModel: WelcomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var content: some View {
        VStack(spacing: 16) {
            Text("🇦🇪 مرحباً")
                .font(.largeTitle.bold())
                .foregroundColor(.green)

            Text(viewModel.text)
                .font(.title2)
                .multilineTextAlignment(.trailing)
                .environment(\.layoutDirection, .rightToLeft)
                .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.green.opacity(0.1))
        
    }
}
