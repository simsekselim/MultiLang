//
//  WelcomeContentAR.swift
//  MultiLang
//
//  Language: Arabic
//

import SwiftUI

struct WelcomeContentAR: View {
    let text: String

    var body: some View {
        VStack(spacing: 16) {
            Text("🇦🇪 مرحباً")
                .font(.largeTitle.bold())
                .foregroundColor(.green)

            Text(text)
                .font(.title2)
                .multilineTextAlignment(.trailing)
                .environment(\.layoutDirection, .rightToLeft)
                .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.green.opacity(0.1))
    }

    static func register() {
        WelcomeContentRegistry.register(.ar) { text in
            AnyView(WelcomeContentAR(text: text))
        }
    }
}
