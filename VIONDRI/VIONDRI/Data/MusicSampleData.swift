//
//  MusicSampleData.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Data/MusicSampleData.swift

import Foundation

struct MusicSampleData {
    
    // GHI CHÚ: Tạo ra các bài hát mẫu.
    // Tạm thời dùng tên SF Symbols cho albumArt để tiện lợi.
    static let song1 = Song(title: "Lo-Fi Chill", artist: "Viondri Beats", albumArt: "moon.stars.fill")
    static let song2 = Song(title: "Ambient Focus", artist: "Synth Waves", albumArt: "waveform.path.ecg")
    static let song3 = Song(title: "Classical Mind", artist: "Piano Dreams", albumArt: "music.quarternote.3")
    static let song4 = Song(title: "Nature Sounds", artist: "Forest Echo", albumArt: "leaf.fill")
    
    // GHI CHÚ: Tạo một playlist mẫu chứa các bài hát trên.
    static let focusPlaylist = Playlist(
        name: "Focus Zone",
        description: "Your daily dose of concentration music.",
        songs: [song1, song2, song3, song4]
    )
}
