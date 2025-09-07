//
//  Board.swift
//  VIONDRI
//
//  Created by huy bin on 24/8/25.
//

// VIONDRI/Models/Board.swift

import Foundation
import SwiftData

@Model
final class Board: Identifiable {
    @Attribute(.unique) var id: String
    var name: String
    var creationDate: Date
    
    // Mối quan hệ một-nhiều: Một board có nhiều element.
    @Relationship(deleteRule: .cascade, inverse: \DraftElement.board)
    var elements: [DraftElement]? = []
    
    init(name: String) {
        self.id = UUID().uuidString
        self.name = name
        self.creationDate = Date()
    }
}
