//
//  AddEditCategoryView.swift
//  VIONDRI
//
//  Created by huy bin on 7/9/25.
//

// VIONDRI/Views/Subviews/Planner/AddEditCategoryView.swift

import SwiftUI

struct AddEditCategoryView: View {
    // Nhận category cần sửa, nếu là nil thì là chế độ thêm mới
    let category: Category?
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    // State cho các trường nhập liệu
    @State private var name: String = ""
    @State private var color: Color = .blue // Màu mặc định
    
    // Xác định xem đây là chế độ sửa hay không
    private var isEditing: Bool {
        category != nil
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Tên Category")) {
                    TextField("Ví dụ: Học SwiftUI, Dự án cá nhân...", text: $name)
                }
                
                Section(header: Text("Chọn màu")) {
                    // Dùng ColorPicker có sẵn của SwiftUI
                    ColorPicker("Màu sắc Category", selection: $color, supportsOpacity: false)
                }
            }
            .navigationTitle(isEditing ? "Sửa Category" : "Tạo Category Mới")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Hủy") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Lưu") {
                        save()
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            // GHI CHÚ: Tải dữ liệu vào các @State khi view xuất hiện
            .onAppear(perform: loadData)
        }
    }
    
    private func loadData() {
        if let category = category {
            // Nếu là chế độ sửa, lấy dữ liệu từ category đã có
            name = category.name
            color = category.color
        }
    }
    
    private func save() {
        if let category = category {
            // Chế độ sửa: Cập nhật category đã có
            category.name = name
            category.hexColor = color.toHex() ?? "000000"
        } else {
            // Chế độ thêm mới: Tạo category mới
            let newCategory = Category(name: name, hexColor: color.toHex() ?? "000000")
            modelContext.insert(newCategory)
        }
    }
}

// GHI CHÚ: Cập nhật lại extension của Color để có hàm toHex()
// Trong file `Helpers/Color+Extension.swift`
extension Color {
    // ... (hàm init(hex:) giữ nguyên)
    
    // Hàm mới để chuyển Color thành mã Hex
    func toHex() -> String? {
        guard let components = cgColor?.components, components.count >= 3 else {
            return nil
        }
        
        let r = Float(components[0])
        let g = Float(components[1])
        let b = Float(components[2])
        
        return String(format: "%02lX%02lX%02lX", lroundf(r * 255), lroundf(g * 255), lroundf(b * 255))
    }
}
