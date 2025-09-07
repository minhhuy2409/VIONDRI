//
//  DraftElement.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONdri/Models/DraftElement.swift (GIẢI PHÁP LƯU ENUM DƯỚI DẠNG STRING)

import Foundation
import SwiftData
import CoreGraphics

// Enum ElementType không thay đổi
enum ElementType: String, Codable {
    case text
    case symbol
    case imageSticker
}

@Model
final class DraftElement: Identifiable {
    @Attribute(.unique) var id: String
    var creationDate: Date
    
    // GHI CHÚ: THAY ĐỔI CỐT LÕI Ở ĐÂY
    // 1. Thuộc tính này sẽ được lưu vào DB. Nó là một String đơn giản.
    // Dùng private để tránh sử dụng nhầm từ bên ngoài.
    @Attribute(originalName: "elementType") private var elementTypeRawValue: String
    
    // 2. Thuộc tính tính toán (computed property) để chúng ta sử dụng trong code.
    // Nó không được lưu vào DB. Nó chỉ là một "cổng giao tiếp".
    var elementType: ElementType {
        get {
            // Khi đọc, chuyển String thành Enum
            return ElementType(rawValue: elementTypeRawValue) ?? .text
        }
        set {
            // Khi ghi, gán rawValue (String) của Enum mới vào
            elementTypeRawValue = newValue.rawValue
        }
    }
    
    var content: String
    var positionX: Double
    var positionY: Double
    var width: Double
    var height: Double
    var rotation: Double = 0.0
    var zIndex: Double = 0.0
    var fontName: String = "System"
    var board: Board?
    
    init(elementType: ElementType, content: String, position: CGPoint, size: CGSize = CGSize(width: 150, height: 50)) {
        self.id = UUID().uuidString
        self.creationDate = Date()
        self.elementTypeRawValue = elementType.rawValue // Gán giá trị ban đầu cho thuộc tính lưu trữ
        self.content = content
        self.positionX = position.x
        self.positionY = position.y
        self.width = size.width
        self.height = size.height
    }
}
