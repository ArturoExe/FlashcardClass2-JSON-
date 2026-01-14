//
//  CLASS_02App.swift
//  CLASS_02
//
//  Created by Arturo Martinez on 1/5/26.
//

import SwiftUI

@main
struct CLASS_02App: App {
    @StateObject private var store = DeckStore()

    var body: some Scene {
            WindowGroup {
                NavigationStack {
                    DeckListView()
                }
                .environmentObject(store)
            }
        }
}
