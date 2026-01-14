//
//  Flashcard.swift
//  CLASS_02
//
//  Created by Arturo Martinez on 1/5/26.
//

import Foundation

struct Flashcard: Identifiable, Codable, Equatable {
    var id: UUID
    var front: String
    var back: String

    init(id: UUID = UUID(), front: String, back: String) {
        self.id = id
        self.front = front
        self.back = back
    }
}
