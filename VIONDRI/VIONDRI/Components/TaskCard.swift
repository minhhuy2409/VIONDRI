//
//  TaskCard.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONdri/Components/TaskCard.swift

import SwiftUI
import SwiftData

struct TaskCard: View {
    @Bindable var task: TaskItem
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                .font(.title2)
                .foregroundColor(task.isCompleted ? .green : priorityColor)
                .onTapGesture { withAnimation { task.isCompleted.toggle() } }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(task.title)
                    .font(.headline)
                    .strikethrough(task.isCompleted, color: .secondary)
                
                if !task.detail.isEmpty {
                    Text(task.detail)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
                
                HStack(spacing: 12) {
                    // GHI CHÚ: ĐÃ SỬA LỖI Ở ĐÂY
                    Text(task.dueDate, style: .date)
                        .font(.caption)
                        .foregroundColor(deadlineColor)
                    
                    if let category = task.category {
                        Text(category.name)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(category.color.opacity(0.2))
                            .foregroundColor(category.color)
                            .cornerRadius(8)
                    }
                }
            }
            Spacer()
        }
        .padding()
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .cornerRadius(12)
        .opacity(task.isCompleted ? 0.7 : 1.0)
    }
    
    private var priorityColor: Color {
        switch task.priority {
        case .high: return .red
        case .medium: return .orange
        case .low: return .blue
        }
    }
    
    private var deadlineColor: Color {
        let remainingDays = Calendar.current.dateComponents([.day], from: Date(), to: task.dueDate).day ?? 0
        if task.isCompleted {
            return .secondary
        }
        if remainingDays < 1 { return .red }
        if remainingDays < 3 { return .orange }
        return .secondary
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: TaskItem.self, Category.self, configurations: config)
    
    let sampleCategory = Category(name: "Học tập", hexColor: "007AFF")
    let sampleTask = TaskItem(title: "Làm bài tập SwiftUI", detail: "Hoàn thành phần quản lý Category", dueDate: Date().addingTimeInterval(86400))
    sampleTask.category = sampleCategory
    
    container.mainContext.insert(sampleCategory)
    container.mainContext.insert(sampleTask)
    
    return TaskCard(task: sampleTask)
        .padding()
        .modelContainer(container)
}
