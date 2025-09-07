//
//  Playlist.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

import Foundation

struct Playlist: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let songs: [Song]
}
