//
//  SettingsService.swift
//  VIONDRI
//
//  Created by huy bin on 7/9/25.
//

// VIONdri/State & Managers/SettingsService.swift

import Foundation
import SwiftUI

class SettingsService {
    // Dùng UserDefaults trực tiếp
    private let defaults = UserDefaults.standard
    
    // Khai báo các key để tránh gõ nhầm
    private enum Keys {
        static let selectedThemeID = "selectedThemeID"
        static let customColorHex = "customThemePrimaryColorHex"
    }
    
    // MARK: - Theme ID
    func saveThemeID(_ id: String) {
        defaults.set(id, forKey: Keys.selectedThemeID)
    }
    
    func loadThemeID() -> String {
        defaults.string(forKey: Keys.selectedThemeID) ?? Theme.defaultTheme.id
    }
    
    // MARK: - Custom Color
    func saveCustomColorHex(_ hex: String) {
        defaults.set(hex, forKey: Keys.customColorHex)
    }
    
    func loadCustomColorHex() -> String {
        defaults.string(forKey: Keys.customColorHex) ?? "8E8E93"
    }
}
