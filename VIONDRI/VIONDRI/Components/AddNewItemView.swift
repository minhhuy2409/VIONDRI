//
//  AddNewItemView.swift
//  VIONDRI
//
//  Created by huy bin on 7/9/25.
//

// VIONdri/Components/AddNewItemView.swift

import SwiftUI

struct AddNewItemView: View {
    let title: String
    let placeholder: String
    var onSave: (String) -> Void
    
    @Environment(\.dismiss) private var dismiss
    @State private var itemName: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Tên")) {
                    TextField(placeholder, text: $itemName)
                        .autocorrectionDisabled() // Tắt tự động sửa lỗi cho tiện
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Hủy") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Lưu") {
                        // Gọi closure onSave và truyền tên đã được cắt bỏ khoảng trắng
                        onSave(itemName.trimmingCharacters(in: .whitespaces))
                        dismiss()
                    }
                    .disabled(itemName.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}

#Preview {
    AddNewItemView(
        title: "Tạo mục mới",
        placeholder: "Nhập tên...",
        onSave: { name in
            print("Đã lưu với tên: \(name)")
        }
    )
}
