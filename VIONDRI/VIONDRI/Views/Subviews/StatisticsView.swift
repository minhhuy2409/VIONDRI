//
//  StatisticsView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Views/Subviews/Profile/StatisticsView.swift
// (Tạo thư mục con Profile trong Subviews nhé)

import SwiftUI
import SwiftData

struct StatisticsView: View {
    // GHI CHÚ: Truy vấn TẤT CẢ các task. Chúng ta sẽ lọc chúng trong code.
    @Query(sort: \TaskItem.creationDate) private var allTasks: [TaskItem] 
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // GHI CHÚ: Gọi ChartCardView và truyền dữ liệu đã được xử lý vào.
                ChartCardView(stats: processTaskData())
                
                // Sau này mình có thể thêm các biểu đồ khác ở đây
                // Ví dụ: Biểu đồ tròn, ...
            }
            .padding()
        }
        .navigationTitle("Thống kê")
        .background(Color(.systemGray6).ignoresSafeArea())
    }
    
    // GHI CHÚ: Đây là hàm xử lý logic quan trọng nhất.
    private func processTaskData() -> [TaskCompletionStat] {
        var stats: [TaskCompletionStat] = []
        let calendar = Calendar.current
        
        // Lấy 7 ngày gần nhất, bao gồm hôm nay
        for i in (0..<7).reversed() {
            // Lấy ngày cần xét (VD: hôm nay, hôm qua, hôm kia...)
            guard let date = calendar.date(byAdding: .day, value: -i, to: Date()) else {
                continue
            }
            
            // Lọc ra các task đã hoàn thành TRONG ngày đó.
            let completedTasksInDay = allTasks.filter {
                $0.isCompleted && calendar.isDate($0.dueDate, inSameDayAs: date)
            }
            
            // Tạo một mục dữ liệu cho ngày đó và thêm vào mảng.
            let stat = TaskCompletionStat(date: date, count: completedTasksInDay.count)
            stats.append(stat)
        }
        
        return stats
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    // GHI CHÚ: Sửa Task.self thành TaskItem.self
    let container = try! ModelContainer(for: TaskItem.self, configurations: config)
    
    // Chèn dữ liệu mẫu
    let calendar = Calendar.current
    for i in 0..<10 {
        let date = calendar.date(byAdding: .day, value: -i, to: Date())!
        // GHI CHÚ: Sửa Task(...) thành TaskItem(...)
        let task = TaskItem(title: "Task \(i)", dueDate: date, priority: .medium)
        if i % 2 == 0 { // Giả lập task chẵn là đã hoàn thành
            task.isCompleted = true
        }
        container.mainContext.insert(task)
    }
    
    return NavigationStack {
        StatisticsView()
            .modelContainer(container)
    }
}
