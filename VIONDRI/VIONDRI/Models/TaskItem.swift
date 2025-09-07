//
//  Task.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Models/TaskItem.swift
import Foundation
import SwiftData

@Model
final class TaskItem: Identifiable {
    @Attribute(.unique) var id: String
    var title: String
    var detail: String
    var creationDate: Date
    var dueDate: Date
    var priority: Priority
    var isCompleted: Bool
    var category: Category?
    
    init(title: String, detail: String = "", dueDate: Date, priority: Priority = .medium) {
        self.id = UUID().uuidString
        self.title = title
        self.detail = detail
        self.creationDate = Date()
        self.dueDate = dueDate
        self.priority = priority
        self.isCompleted = false
    }
}

enum Priority: String, Codable, CaseIterable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"
}
