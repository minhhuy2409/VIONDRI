//
//  Theme.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Models/Theme.swift

import SwiftUI

// GHI CHÚ: Dùng struct vì Theme là một bộ giá trị không thay đổi.
struct Theme: Identifiable, Equatable, Codable {
    let id: String
    let name: String
    let primaryColor: Color // Màu chính của app
    let secondaryColor: Color // Màu nền, màu phụ
    
    // GHI CHÚ: Để Codable có thể hoạt động với Color, chúng ta cần một bước trung gian.
    // Chúng ta sẽ lưu màu dưới dạng dữ liệu RGB.
    
    // CodingKeys để ánh xạ tên thuộc tính với JSON
    enum CodingKeys: String, CodingKey {
        case id, name, primaryColor, secondaryColor
    }

    // Custom Encoder
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        
        let primaryRGBA = primaryColor.rgba
        try container.encode([primaryRGBA.red, primaryRGBA.green, primaryRGBA.blue, primaryRGBA.alpha], forKey: .primaryColor)
        
        let secondaryRGBA = secondaryColor.rgba
        try container.encode([secondaryRGBA.red, secondaryRGBA.green, secondaryRGBA.blue, secondaryRGBA.alpha], forKey: .secondaryColor)
    }

    // Custom Initializer for Decoder
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        name = try container.decode(String.self, forKey: .name)
        
        let primaryRGBA = try container.decode([CGFloat].self, forKey: .primaryColor)
        primaryColor = Color(.sRGB, red: primaryRGBA[0], green: primaryRGBA[1], blue: primaryRGBA[2], opacity: primaryRGBA[3])
        
        let secondaryRGBA = try container.decode([CGFloat].self, forKey: .secondaryColor)
        secondaryColor = Color(.sRGB, red: secondaryRGBA[0], green: secondaryRGBA[1], blue: secondaryRGBA[2], opacity: secondaryRGBA[3])
    }
    
    // Normal initializer
    init(id: String, name: String, primaryColor: Color, secondaryColor: Color) {
        self.id = id
        self.name = name
        self.primaryColor = primaryColor
        self.secondaryColor = secondaryColor
    }
}

// GHI CHÚ: Một extension nhỏ để giúp việc chuyển đổi Color sang RGBA dễ dàng hơn.
// Tạo một file mới: `Helpers/Extensions.swift` và thêm code này vào.
// Nếu đã có file, chỉ cần thêm extension này vào.
extension Color {
    var rgba: (red: CGFloat, green: CGFloat, blue: CGFloat, alpha: CGFloat) {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        UIColor(self).getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        return (red, green, blue, alpha)
    }
}

// GHI CHÚ: Danh sách các theme có sẵn.
extension Theme {
    static let defaultTheme = Theme(id: "default", name: "Default", primaryColor: .purple, secondaryColor: Color(.systemGray6))
    static let forestTheme = Theme(id: "forest", name: "Forest", primaryColor: .green, secondaryColor: Color(red: 0.9, green: 1.0, blue: 0.9))
    static let oceanTheme = Theme(id: "ocean", name: "Ocean", primaryColor: .blue, secondaryColor: Color(red: 0.9, green: 0.95, blue: 1.0))
    static let sunsetTheme = Theme(id: "sunset", name: "Sunset", primaryColor: .orange, secondaryColor: Color(red: 1.0, green: 0.9, blue: 0.85))
    
    static let allThemes: [Theme] = [defaultTheme, forestTheme, oceanTheme, sunsetTheme]
}
