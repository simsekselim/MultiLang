//
//  WelcomeContentTR.swift
//  MultiLang
//
//  Language: Turkish
//

import SwiftUI

struct WelcomeContentTR: View {
    let text: String

    var body: some View {
        VStack {
            Text("🇹🇷 Hoş Geldin")
                .font(.largeTitle.bold())
                .foregroundColor(.red)

            Text(text)
                .font(.title2)
                .foregroundColor(.black)
                .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.yellow.opacity(0.2))
    }

    static func register() {
        WelcomeContentRegistry.register(.tr) { text in
            AnyView(WelcomeContentTR(text: text))
        }
    }
}
