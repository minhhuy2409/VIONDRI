//
//  Category.swift
//  VIONDRI
//
//  Created by huy bin on 7/9/25.
//

// VIONDRI/Models/Category.swift

import Foundation
import SwiftData
import SwiftUI // Import SwiftUI để dùng được Color

@Model
final class Category: Identifiable {
    @Attribute(.unique) var id: String
    var name: String
    
    // GHI CHÚ: Lưu màu dưới dạng mã Hex String để tương thích với SwiftData
    var hexColor: String
    
    // Mối quan hệ một-nhiều: Một category có thể có nhiều task
    @Relationship(deleteRule: .nullify, inverse: \TaskItem.category)
    var tasks: [TaskItem]? = []
    
    // Thuộc tính tính toán để dễ dàng sử dụng Color trong code
    var color: Color {
        Color(hex: hexColor) ?? .gray
    }
    
    init(name: String, hexColor: String) {
        self.id = UUID().uuidString
        self.name = name
        self.hexColor = hexColor
    }
}

// GHI CHÚ: Thêm một extension cho Color để nó có thể làm việc với mã Hex.
// Tạo một file mới `Helpers/Color+Extension.swift` và thêm code này vào.
extension Color {
    init?(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        var r: CGFloat = 0.0
        var g: CGFloat = 0.0
        var b: CGFloat = 0.0
        var a: CGFloat = 1.0
        let length = hexSanitized.count

        guard Scanner(string: hexSanitized).scanHexInt64(&rgb) else { return nil }

        if length == 6 {
            r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
            g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
            b = CGFloat(rgb & 0x0000FF) / 255.0
        } else if length == 8 {
            r = CGFloat((rgb & 0xFF000000) >> 24) / 255.0
            g = CGFloat((rgb & 0x00FF0000) >> 16) / 255.0
            b = CGFloat((rgb & 0x0000FF00) >> 8) / 255.0
            a = CGFloat(rgb & 0x000000FF) / 255.0
        } else {
            return nil
        }
        self.init(red: r, green: g, blue: b, opacity: a)
    }
}
