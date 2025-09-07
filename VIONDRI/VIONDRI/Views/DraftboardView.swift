//
//  DraftboardView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONdri/Views/DraftboardView.swift

import SwiftUI
import SwiftData

struct DraftboardView: View {
    // Nhận vào một board cụ thể để làm việc.
    // @Bindable cho phép chúng ta thêm/sửa các element của board này.
    @Bindable var board: Board
    
    @Environment(\.modelContext) private var modelContext
    
    // State để điều khiển việc hiển thị sheet chọn sticker
    @State private var showingStickerPicker = false
    
    var body: some View {
        ZStack {
            // Background cho canvas
            Color(.systemGray5).ignoresSafeArea()
            
            // Hiển thị các element của board hiện tại
            if let elements = board.elements {
                ForEach(elements) { element in
                    ElementView(element: element)
                }
            }
            
            // Hiển thị thông báo nếu board trống
            if (board.elements ?? []).isEmpty {
                ContentUnavailableView(
                    "Bảng nháp trống",
                    systemImage: "sparkles",
                    description: Text("Nhấn '+' để thêm ý tưởng đầu tiên của bạn.")
                )
            }
        }
        .navigationTitle(board.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Menu {
                    Button(action: addTextElement) {
                        Label("Thêm văn bản", systemImage: "text.bubble")
                    }
                    Button(action: { showingStickerPicker = true }) {
                        Label("Thêm sticker", systemImage: "face.smiling")
                    }
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
            }
        }
        .sheet(isPresented: $showingStickerPicker) {
            StickerPickerView { sticker in
                // Gọi hàm addStickerElement với sticker được chọn từ sheet
                addStickerElement(sticker: sticker)
            }
        }
    }
    
    // Hàm tạo vị trí ngẫu nhiên cho element mới
    private func randomPosition() -> CGPoint {
        let screenRect = UIScreen.main.bounds
        let centerX = screenRect.midX
        let centerY = screenRect.midY
        
        let x = Double.random(in: (centerX - 100)...(centerX + 100))
        let y = Double.random(in: (centerY - 150)...(centerY + 150))
        return CGPoint(x: x, y: y)
    }
    
    // Hàm thêm một element dạng text
    private func addTextElement() {
        withAnimation {
            let newElement = DraftElement(
                elementType: .text,
                content: "Ý tưởng mới...",
                position: randomPosition(),
                size: CGSize(width: 200, height: 80)
            )
            newElement.board = board
            board.elements?.append(newElement)
        }
    }
    
    // Hàm thêm một element dạng sticker (nhận sticker từ picker)
    private func addStickerElement(sticker: Sticker) {
        withAnimation {
            let newElement = DraftElement(
                elementType: sticker.type,
                content: sticker.id,
                position: randomPosition(),
                size: CGSize(width: 80, height: 80)
            )
            newElement.board = board
            board.elements?.append(newElement)
        }
    }
}

#Preview {
    // Để preview, chúng ta cần tạo một ModelContainer và một Board mẫu
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Board.self, DraftElement.self, configurations: config)
    
    let sampleBoard = Board(name: "My Awesome Board")
    
    // Tạo một vài element mẫu và gán chúng cho board
    let element1 = DraftElement(elementType: .text, content: "Hello", position: CGPoint(x: 150, y: 200))
    let element2 = DraftElement(elementType: .symbol, content: "star.fill", position: CGPoint(x: 300, y: 400))
    element1.board = sampleBoard
    element2.board = sampleBoard
    
    // Chèn tất cả vào context
    container.mainContext.insert(sampleBoard)
    container.mainContext.insert(element1)
    container.mainContext.insert(element2)
    
    return NavigationStack {
        DraftboardView(board: sampleBoard)
            .modelContainer(container)
    }
}
