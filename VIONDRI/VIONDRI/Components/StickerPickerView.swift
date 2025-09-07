//
//  StickerPickerView.swift
//  VIONDRI
//
//  Created by huy bin on 24/8/25.
//

// VIONdri/Components/StickerPickerView.swift

import SwiftUI

// GHI CHÚ: Struct để định nghĩa một sticker
struct Sticker: Identifiable {
    let id: String
    let type: ElementType
}

struct StickerPickerView: View {
    // GHI CHÚ: Một closure để trả sticker được chọn về cho DraftboardView
    var onStickerSelected: (Sticker) -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    // GHI CHÚ: Danh sách tất cả các sticker
    let allStickers: [Sticker] = [
        // SF Symbols
        Sticker(id: "star.fill", type: .symbol),
        Sticker(id: "heart.fill", type: .symbol),
        Sticker(id: "lightbulb.fill", type: .symbol),
        Sticker(id: "flame.fill", type: .symbol),
        Sticker(id: "book.fill", type: .symbol),
        Sticker(id: "graduationcap.fill", type: .symbol),
        // Sticker từ Assets - Tên phải khớp với tên trong Assets.xcassets
        Sticker(id: "sticker_coffee", type: .imageSticker),
        Sticker(id: "sticker_laptop", type: .imageSticker),
        Sticker(id: "sticker_book", type: .imageSticker),
    ]
    
    private let columns: [GridItem] = Array(repeating: .init(.flexible()), count: 4)
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(allStickers) { sticker in
                        Button(action: {
                            onStickerSelected(sticker)
                            dismiss()
                        }) {
                            // Hiển thị sticker
                            switch sticker.type {
                            case .symbol:
                                Image(systemName: sticker.id)
                                    .font(.largeTitle)
                                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 80)
                                    .background(.thinMaterial)
                                    .cornerRadius(12)
                            case .imageSticker:
                                Image(sticker.id)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .padding(8)
                                    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 80)
                                    .background(.thinMaterial)
                                    .cornerRadius(12)
                            default:
                                EmptyView()
                            }
                        }
                        .tint(.primary) // Đảm bảo sticker có màu gốc
                    }
                }
                .padding()
            }
            .navigationTitle("Chọn Sticker")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Đóng") { dismiss() }
                }
            }
        }
    }
}
