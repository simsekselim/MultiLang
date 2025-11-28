//
//  WelcomeData.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import Foundation

struct WelcomeData {
    static let message = Welcome(
        id: 1,
        title: [
            .tr: "Uygulamamıza Hoş Geldiniz!",
            .en: "Welcome to our App!",
            .ar: "مرحباً بك في تطبيقنا!"
        ]
    )
}
