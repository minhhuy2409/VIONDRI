//
//  ThemePreviewTile.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Components/ThemePreviewTile.swift

import SwiftUI

struct ThemePreviewTile: View {
    let theme: Theme
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                // Hiển thị màu nền của theme
                RoundedRectangle(cornerRadius: 12)
                    .fill(theme.secondaryColor)
                
                // Hiển thị màu chính của theme
                Circle()
                    .fill(theme.primaryColor)
                    .frame(width: 40, height: 40)
                    .padding(10)
            }
            .frame(height: 100)
            .overlay(
                // GHI CHÚ: Hiển thị viền xanh nếu theme đang được chọn.
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? .blue : Color.clear, lineWidth: 3)
            )
            
            Text(theme.name)
                .font(.caption)
                .fontWeight(.medium)
        }
    }
}

#Preview {
    HStack {
        ThemePreviewTile(theme: .forestTheme, isSelected: true)
        ThemePreviewTile(theme: .oceanTheme, isSelected: false)
    }
    .padding()
}
