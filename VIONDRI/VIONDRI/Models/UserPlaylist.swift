//
//  UserPlaylist.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Models/UserPlaylist.swift

import Foundation
import SwiftData

@Model
final class UserPlaylist: Identifiable {
    @Attribute(.unique) var id: String
    var name: String
    var creationDate: Date
    
    // Mối quan hệ một-nhiều: Một playlist có nhiều bài hát.
    // Dùng .cascade để khi xóa playlist, các bài hát cũng bị xóa theo.
    @Relationship(deleteRule: .cascade, inverse: \LocalSong.playlist)
    var songs: [LocalSong]? = []
    
    init(name: String) {
        self.id = UUID().uuidString
        self.name = name
        self.creationDate = Date()
    }
}
