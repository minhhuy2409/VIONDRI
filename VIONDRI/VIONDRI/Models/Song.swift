//
//  Song.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Models/Song.swift

import Foundation

// GHI CHÚ: Đây là struct, không phải @Model, vì chúng ta sẽ dùng dữ liệu mẫu.
// Chúng ta không lưu thông tin bài hát vào database của app.
struct Song: Identifiable, Equatable {
    let id = UUID()
    let title: String
    let artist: String
    let albumArt: String // Sẽ dùng tên SF Symbol hoặc tên ảnh trong Assets
}


