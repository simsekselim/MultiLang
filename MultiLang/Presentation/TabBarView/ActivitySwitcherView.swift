//
//  ActivitySwitcherView.swift
//  MultiLang
//
//  Created by selim on 26.11.2025.
//

import SwiftUI

struct ActivitySwitcherView: View {
    @ObservedObject var coordinator: AppCoordinator
    @State private var showingMenu = false

    var body: some View {
        Menu {
            ForEach(Activity.allCases, id: \.self) { activity in
                Button(action: {
                    coordinator.switchActivity(to: activity)
                }) {
                    HStack {
                        Text(activity.displayName)
                    }
                }
            }
        } label: {
            VStack(spacing: 4) {
                Text("Apps")
                    .font(.caption2)
            }
            .foregroundColor(showingMenu ? .blue : .primary)
        }
        .onChange(of: showingMenu) { _, newValue in
        }
    }
}
