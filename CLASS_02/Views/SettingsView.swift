//
//  SettingsView.swift
//  CLASS_02
//
//  Created by Arturo Martinez on 1/5/26.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("shuffleCards") private var shuffleCards = true
    @AppStorage("cardsPerSession") private var cardsPerSession = 10
    @AppStorage("showBackFirst") private var showBackFirst = false

    var body: some View {
        Form {
            Section("Study") {
                Toggle("Shuffle cards", isOn: $shuffleCards)
                Toggle("Show back first", isOn: $showBackFirst)
                Stepper("Cards per session: \(cardsPerSession)",
                        value: $cardsPerSession,
                        in: 1...50)
            }

            Section("What’s happening?") {
                Text("These values persist using UserDefaults via @AppStorage.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Settings")
    }
}
