//
//  CategoryManagerView.swift
//  VIONDRI
//
//  Created by huy bin on 7/9/25.
//

// VIONDRI/Views/Subviews/Planner/CategoryManagerView.swift

import SwiftUI
import SwiftData

struct CategoryManagerView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Category.name) private var categories: [Category]
    
    // State để điều khiển sheet thêm/sửa
    @State private var showingCategorySheet = false
    @State private var categoryToEdit: Category?
    
    var body: some View {
        List {
            ForEach(categories) { category in
                HStack {
                    // Hiển thị một chấm tròn màu
                    Circle()
                        .fill(category.color)
                        .frame(width: 15, height: 15)
                    
                    Text(category.name)
                    
                    Spacer()
                    
                    // Nút Edit
                    Button {
                        categoryToEdit = category
                        showingCategorySheet = true
                    } label: {
                        Image(systemName: "pencil")
                    }
                    .buttonStyle(.borderless) // Loại bỏ style mặc định của button trong List
                }
            }
            .onDelete(perform: deleteCategory)
        }
        .navigationTitle("Quản lý Category")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    categoryToEdit = nil // Đảm bảo đang ở chế độ thêm mới
                    showingCategorySheet = true
                }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingCategorySheet) {
            // Khi sheet đóng lại, reset categoryToEdit
            categoryToEdit = nil
        } content: {
            // Hiển thị view để thêm hoặc sửa
            AddEditCategoryView(category: categoryToEdit)
        }
    }
    
    private func deleteCategory(at offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(categories[index])
            }
        }
    }
}

#Preview {
    // Gói gọn logic chuẩn bị vào một khối do-catch
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Category.self, configurations: config)
        
        // Chèn dữ liệu mẫu
        container.mainContext.insert(Category(name: "Học tập", hexColor: "007AFF"))
        container.mainContext.insert(Category(name: "Công việc", hexColor: "34C759"))
        
        // Trả về View sau khi đã chuẩn bị xong
        return NavigationStack {
            CategoryManagerView()
                .modelContainer(container)
        }
    } catch {
        // Nếu có lỗi, trả về một Text báo lỗi
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}
