//
//  WelcomeContentEN.swift
//  MultiLang
//
//  Language: English
//

import SwiftUI

struct WelcomeContentEN: View {
    let text: String

    var body: some View {
        VStack(spacing: 20) {
            Text("🇬🇧 Welcome")
                .font(.largeTitle.weight(.semibold))
                .foregroundColor(.blue)

            Text(text)
                .font(.title3)
                .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.blue.opacity(0.1))
    }

    static func register() {
        WelcomeContentRegistry.register(.en) { text in
            AnyView(WelcomeContentEN(text: text))
        }
    }
}
