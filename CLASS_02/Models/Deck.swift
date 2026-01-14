//
//  Deck.swift
//  CLASS_02
//
//  Created by Arturo Martinez on 1/5/26.
//

import Foundation

struct Deck: Identifiable, Codable, Equatable {
    var id: UUID
    var name: String
    var cards: [Flashcard]

    init(id: UUID = UUID(), name: String, cards: [Flashcard]) {
        self.id = id
        self.name = name
        self.cards = cards
    }
}
