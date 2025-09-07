//
//  ElementView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Components/ElementView.swift (CẬP NHẬT LỚN)

import SwiftUI
import SwiftData

struct ElementView: View {
    @Bindable var element: DraftElement
    
    @State private var isEditing: Bool = false
    @FocusState private var isFocused: Bool
    @GestureState private var dragOffset: CGSize = .zero
    
    // GHI CHÚ: TÁCH BODY CHÍNH RA
    var body: some View {
        ZStack {
            // Sử dụng GeometryReader để tính toán vị trí toolbar
            GeometryReader { geometry in
                elementContent
                    .background(elementBackground)
                    .overlay(editBorder) // Overlay viền xanh
                    // Overlay thanh công cụ
                    .overlay(alignment: toolbarAlignment(for: geometry)) {
                        if isEditing {
                            editingToolbar
                                .offset(y: toolbarVerticalOffset(for: geometry))
                        }
                    }
                    .onTapGesture(count: 2) {
                        guard element.elementType == .text else { return }
                        isEditing = true
                        isFocused = true
                    }
            }
        }
        .frame(width: element.width, height: element.height)
        .position(x: element.positionX + dragOffset.width, y: element.positionY + dragOffset.height)
        .gesture(dragGesture)
    }
    
    // GHI CHÚ: TÁCH PHẦN NỘI DUNG (Content) RA MỘT BIẾN RIÊNG
    @ViewBuilder
    private var elementContent: some View {
        switch element.elementType {
        case .text:
            if isEditing {
                TextEditor(text: $element.content)
                    .font(Font.custom(element.fontName, size: 17))
                    .padding(5)
                    .focused($isFocused)
            } else {
                Text(element.content)
                    .font(Font.custom(element.fontName, size: 17))
                    .padding()
                    .multilineTextAlignment(.center)
            }
        case .symbol:
            Image(systemName: element.content)
                .font(.system(size: element.width * 0.8))
                .foregroundColor(.primary)
        case .imageSticker:
            Image(element.content)
                .resizable()
                .aspectRatio(contentMode: .fit)
        }
    }
    
    // GHI CHÚ: TÁCH PHẦN NỀN (Background) RA MỘT BIẾN RIÊNG
    private var elementBackground: some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(Color(uiColor: .systemBackground).opacity(0.8))
            .shadow(radius: 5)
    }
    
    // GHI CHÚ: TÁCH PHẦN VIỀN XANH (Border) RA MỘT BIẾN RIÊNG
    @ViewBuilder
    private var editBorder: some View {
        if isEditing {
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.blue, lineWidth: 2)
        }
    }
    
    // Tách gesture ra để code gọn hơn
    private var dragGesture: some Gesture {
        DragGesture()
            .updating($dragOffset) { value, state, _ in
                guard !isEditing else { return } // Không cho kéo khi đang sửa text
                state = value.translation
            }
            .onEnded { value in
                guard !isEditing else { return }
                element.positionX += value.translation.width
                element.positionY += value.translation.height
            }
    }
    
    // Thanh công cụ chỉnh sửa
    private var editingToolbar: some View {
        HStack {
            // Nút chọn Font
            Menu {
                // Bạn có thể tạo một mảng các font để lặp qua
                Button("System Default") { element.fontName = "System" }
                Button("Montserrat") { element.fontName = "Montserrat-Regular" }
                Button("Lora") { element.fontName = "Lora-Regular" }
                Button("Roboto Mono") { element.fontName = "RobotoMono-Regular" }
            } label: {
                Image(systemName: "textformat")
            }
            
            Spacer()
            
            // Nút Done
            Button {
                isEditing = false
                isFocused = false // Tắt bàn phím
            } label: {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(.thinMaterial)
        .clipShape(Capsule())
        .shadow(radius: 5)
    }
    
    // Hàm quyết định xem toolbar nên ở trên hay dưới
    private func toolbarAlignment(for geometry: GeometryProxy) -> Alignment {
        let frame = geometry.frame(in: .global)
        // Nếu khoảng trống phía trên không đủ (ví dụ: 80pt), thì hiển thị ở dưới.
        if frame.minY < 80 {
            return .bottom
        } else {
            return .top
        }
    }
    
    // Hàm quyết định khoảng cách offset của toolbar
    private func toolbarVerticalOffset(for geometry: GeometryProxy) -> CGFloat {
        let alignment = toolbarAlignment(for: geometry)
        // Nếu ở trên, đẩy lên. Nếu ở dưới, đẩy xuống.
        let spacing: CGFloat = 10 // Khoảng cách giữa element và toolbar
        return alignment == .top ? -spacing : element.height + spacing
    }
}


#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: DraftElement.self, configurations: config)
    
    let sampleElement = DraftElement(
        elementType: .text,
        content: "Kéo tôi đi!",
        position: CGPoint(x: 200, y: 300)
    )
    container.mainContext.insert(sampleElement)
    
    // GHI CHÚ: Chỉ hiển thị ZStack chứa ElementView, KHÔNG dùng DraftboardView
    return ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        ElementView(element: sampleElement)
    }
    .modelContainer(container)
}
