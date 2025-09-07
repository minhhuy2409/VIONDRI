//
//  TaskData.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Data/TaskData.swift
import Foundation

struct TaskData {
    static let sampleTasks: [TaskItem] = [
        TaskItem(title: "Thiết kế giao diện Planner", dueDate: Date().addingTimeInterval(86400 * 2), priority: .high),
        TaskItem(title: "Viết Model cho ứng dụng", dueDate: Date().addingTimeInterval(86400), priority: .high),
        TaskItem(title: "Nghiên cứu MusicKit API", dueDate: Date().addingTimeInterval(86400 * 4), priority: .medium),
        TaskItem(title: "Mua sách 'SwiftUI for Pro'", dueDate: Date().addingTimeInterval(86400 * 7), priority: .low)
    ]
}
