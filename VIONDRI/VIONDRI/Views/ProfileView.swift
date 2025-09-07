//
//  ProfileView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Views/ProfileView.swift (CẬP NHẬT)

import SwiftUI

struct ProfileView: View {
    @Environment(ThemeManager.self) private var themeManager
    
    // GHI CHÚ: Thêm một State để binding với ColorPicker
    @State private var customColor: Color
    
    // Khởi tạo customColor với màu hiện tại của themeManager
    init() {
        // Cần lấy instance của themeManager để khởi tạo.
        // Vì @Environment chưa có sẵn trong init, chúng ta sẽ tạm bỏ qua
        // và gán trong .onAppear.
        _customColor = State(initialValue: .gray)
    }
    
    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // ... (ProfileHeaderView và Section Thống kê giữ nguyên)

                    // Thẻ "Chọn Theme" được nâng cấp
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Chọn Theme")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        LazyVGrid(columns: columns, spacing: 16) {
                            // Hiển thị các theme có sẵn
                            ForEach(Theme.allThemes) { theme in
                                ThemePreviewTile(
                                    theme: theme,
                                    isSelected: theme.id == themeManager.currentTheme.id && theme.id != "custom"
                                )
                                .onTapGesture {
                                    themeManager.applyTheme(theme)
                                }
                            }
                            
                            // GHI CHÚ: THÊM Ô TÙY CHỈNH MÀU
                            VStack(spacing: 8) {
                                // Dùng ColorPicker
                                ColorPicker(
                                    "Tùy chỉnh",
                                    selection: $customColor,
                                    supportsOpacity: false
                                )
                                .padding(12)
                                .background(themeManager.currentTheme.secondaryColor)
                                .cornerRadius(12)
                                .overlay(
                                    // Hiển thị viền xanh nếu đang chọn theme custom
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(themeManager.currentTheme.id == "custom" ? Color.blue : Color.clear, lineWidth: 3)
                                )
                                
                                Text("Tùy chỉnh")
                                    .font(.caption)
                                    .fontWeight(.medium)
                            }
                        }
                    }
                    .padding()
                    .background(Color(uiColor: .systemBackground))
                    .cornerRadius(12)
                }
                .padding()
            }
            .navigationTitle("Profile")
            .background(themeManager.currentTheme.secondaryColor.ignoresSafeArea())
        }
        .tint(themeManager.currentTheme.primaryColor)
        // GHI CHÚ: Gán màu lần đầu tiên khi view xuất hiện
        .onAppear {
            self.customColor = themeManager.currentTheme.primaryColor
        }
        // GHI CHÚ: Theo dõi sự thay đổi của customColor
        .onChange(of: customColor) { _, newColor in
            // Khi người dùng chọn màu mới, áp dụng nó
            if let hex = newColor.toHex() {
                themeManager.applyCustomColor(hex: hex)
            }
        }
    }
}
