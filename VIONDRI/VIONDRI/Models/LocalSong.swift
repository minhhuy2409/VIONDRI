//
//  LocalSong.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Models/LocalSong.swift

import Foundation
import SwiftData

@Model
final class LocalSong: Identifiable {
    @Attribute(.unique) var id: String
    var title: String
    var artist: String
    var albumArtData: Data? // Dữ liệu ảnh bìa
    var filename: String // Tên file đã lưu trong thư mục của app
    
    // Mối quan hệ ngược lại với Playlist
    var playlist: UserPlaylist?
    
    init(title: String, artist: String = "Nghệ sĩ không xác định", filename: String) {
        self.id = UUID().uuidString
        self.title = title
        self.artist = artist
        self.filename = filename
    }
}
