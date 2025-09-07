//
//  TaskDetailView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONdri/Views/Subviews/Planner/TaskDetailView.swift

import SwiftUI
import SwiftData

struct TaskDetailView: View {
    // Nhận TaskItem cần sửa. @Bindable cho phép sửa trực tiếp.
    @Bindable var task: TaskItem
    
    @Environment(\.dismiss) private var dismiss
    
    // Truy vấn tất cả các category để hiển thị trong Picker
    @Query(sort: \Category.name) private var categories: [Category]
    
    var body: some View {
        Form {
            // Section cho thông tin chính
            Section(header: Text("Chi tiết công việc")) {
                TextField("Tên công việc", text: $task.title)
                
                ZStack(alignment: .topLeading) {
                    if task.detail.isEmpty {
                        Text("Thêm mô tả...")
                            .foregroundColor(.gray.opacity(0.7))
                            .padding(.top, 8)
                            .padding(.leading, 5)
                            .allowsHitTesting(false) // Cho phép nhấn xuyên qua Text này
                    }
                    TextEditor(text: $task.detail)
                        .frame(minHeight: 100)
                }
            }
            
            // Section cho các tùy chọn
            Section(header: Text("Thời gian & Phân loại")) {
                DatePicker("Ngày hết hạn", selection: $task.dueDate, in: Date()..., displayedComponents: .date)
                
                Picker("Độ ưu tiên", selection: $task.priority) {
                    ForEach(Priority.allCases, id: \.self) { priority in
                        Text(priority.rawValue).tag(priority)
                    }
                }
                
                Picker("Category", selection: $task.category) {
                    // Lựa chọn "Không có"
                    Text("Không có").tag(nil as Category?)
                    
                    // Danh sách các category
                    ForEach(categories) { category in
                        Text(category.name).tag(category as Category?)
                    }
                }
            }
        }
        .navigationTitle("Chỉnh sửa Task")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
        // GHI CHÚ: Lên lịch thông báo khi màn hình này đóng lại.
        // Đây là lúc người dùng đã xác nhận các thay đổi của mình.
        .onDisappear {
            NotificationManager.shared.scheduleNotification(for: task)
        }
    }
}


#Preview {
    // Để preview hoạt động, chúng ta cần cung cấp môi trường SwiftData đầy đủ
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: TaskItem.self, Category.self, configurations: config)
        
        // Tạo category mẫu
        let sampleCategory = Category(name: "Học tập", hexColor: "007AFF")
        container.mainContext.insert(sampleCategory)
        
        // Tạo task mẫu và gán category cho nó
        let sampleTask = TaskItem(title: "Làm bài tập SwiftUI", detail: "Hoàn thành phần quản lý Category", dueDate: Date().addingTimeInterval(86400 * 2))
        sampleTask.category = sampleCategory
        container.mainContext.insert(sampleTask)
        
        return NavigationStack {
            TaskDetailView(task: sampleTask)
                .modelContainer(container)
        }
    } catch {
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}
