// VIONdri/State & Managers/ThemeManager.swift (GIẢI PHÁP CUỐI CÙNG)

import SwiftUI

@Observable
class ThemeManager {
    // Chỉ là các thuộc tính bình thường, không có didSet
    var selectedThemeID: String
    var customThemePrimaryColorHex: String
    
    // Một dịch vụ lưu trữ riêng
    private let settingsService = SettingsService()
    
    // Thuộc tính tính toán không đổi
    var currentTheme: Theme {
        if selectedThemeID == "custom" {
            return Theme(id: "custom",
                         name: "Custom",
                         primaryColor: Color(hex: customThemePrimaryColorHex) ?? .gray,
                         secondaryColor: Color(uiColor: .systemGray6))
        }
        return Theme.allThemes.first { $0.id == selectedThemeID } ?? .defaultTheme
    }

    // Khởi tạo
    init() {
        // Gọi service để đọc dữ liệu đã lưu khi khởi tạo
        self.selectedThemeID = settingsService.loadThemeID()
        self.customThemePrimaryColorHex = settingsService.loadCustomColorHex()
    }
    
    // Các hàm public
    func applyTheme(_ theme: Theme) {
        selectedThemeID = theme.id
        
        // GHI CHÚ: Lưu một cách tường minh ở đây
        settingsService.saveThemeID(selectedThemeID)
    }
    
    func applyCustomColor(hex: String) {
        customThemePrimaryColorHex = hex
        selectedThemeID = "custom"
        
        // GHI CHÚ: Lưu một cách tường minh ở đây
        settingsService.saveCustomColorHex(customThemePrimaryColorHex)
        settingsService.saveThemeID(selectedThemeID)
    }
}
