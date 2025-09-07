//
//  PlannerView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Views/PlannerView.swift (CẬP NHẬT)

import SwiftUI
import SwiftData

struct PlannerView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \TaskItem.dueDate) private var tasks: [TaskItem]
    
    // GHI CHÚ: THÊM MỚI
    // State để hiển thị màn hình thêm task mới (sẽ làm sau)
    @State private var showingAddTaskView = false
    
    var body: some View {
        NavigationStack {
            List { // GHI CHÚ: Chuyển sang dùng List để có sẵn chức năng vuốt để xóa
                if tasks.isEmpty {
                    ContentUnavailableView(
                        "Không có công việc nào",
                        systemImage: "checklist.unchecked",
                        description: Text("Nhấn nút '+' để thêm công việc mới.")
                    )
                } else {
                    ForEach(tasks) { task in
                        // GHI CHÚ: THAY ĐỔI LỚN Ở ĐÂY
                        // Bọc TaskCard trong NavigationLink để điều hướng
                        NavigationLink {
                            // Đích đến là TaskDetailView
                            TaskDetailView(task: task)
                        } label: {
                            // Nhãn của link chính là TaskCard
                            TaskCard(task: task)
                        }
                    }
                    // GHI CHÚ: THÊM MỚI - Chức năng vuốt để xóa
                    .onDelete(perform: deleteTask)
                }
            }
            .listStyle(.plain) // Loại bỏ style mặc định của List để trông gọn gàng hơn
            .navigationTitle("Planner")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    NavigationLink {
                        CategoryManagerView()
                    } label: {
                        Image(systemName: "tag.fill")
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: addTask) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
    
    // Hàm để thêm một task mẫu (giữ nguyên)
    private func addTask() {
        withAnimation {
            let newTask = TaskItem( // Sửa ở đây
                title: "Công việc mới",
                dueDate: Date().addingTimeInterval(86400 * 3),
                priority: .medium
            )
            modelContext.insert(newTask)
        }
    }
    
    // GHI CHÚ: THÊM MỚI - Hàm để xóa task
    private func deleteTask(at offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(tasks[index])
            }
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: TaskItem.self, configurations: config)

    for task in TaskData.sampleTasks {
        container.mainContext.insert(task)
    }

    return PlannerView()
        .modelContainer(container)
}
