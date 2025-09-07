//
//  ChartCardView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Components/ChartCardView.swift

import SwiftUI
import Charts // GHI CHÚ: Import framework Swift Charts

// GHI CHÚ: Struct này định nghĩa dữ liệu cho MỘT CỘT trong biểu đồ.
struct TaskCompletionStat: Identifiable {
    let id = UUID()
    let date: Date
    let count: Int
    
    // Thuộc tính này để hiển thị nhãn cho trục X (VD: "T2", "T3")
    var weekday: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "E" // "E" = viết tắt của ngày trong tuần
        return formatter.string(from: date)
    }
}

struct ChartCardView: View {
    // GHI CHÚ: View này nhận vào một mảng dữ liệu để vẽ.
    let stats: [TaskCompletionStat]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Hoạt động 7 ngày qua")
                .font(.headline)
            
            Text("Số task bạn đã hoàn thành mỗi ngày.")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            // GHI CHÚ: Đây là phần vẽ biểu đồ.
            Chart(stats) { stat in
                // Vẽ một cột (BarMark) cho mỗi mục dữ liệu.
                BarMark(
                    x: .value("Ngày", stat.weekday),
                    y: .value("Số Task", stat.count)
                )
                .foregroundStyle(by: .value("Ngày", stat.weekday))
                .cornerRadius(6)
            }
            .chartLegend(.hidden) // Ẩn chú thích màu sắc cho gọn
            .chartYAxis {
                // Chỉ hiển thị các số chẵn trên trục Y để đỡ rối
                AxisMarks(values: .automatic(desiredCount: 5))
            }
            .frame(height: 200) // Đặt chiều cao cố định cho biểu đồ
            .padding(.top)
        }
        .padding()
        .background(Color(uiColor: .systemBackground)) // Dùng màu nền hệ thống
        .cornerRadius(12)
        .shadow(radius: 3)
    }
}

#Preview {
    // Dữ liệu mẫu để preview
    let sampleStats: [TaskCompletionStat] = [
        .init(date: Date().addingTimeInterval(-86400*6), count: 3),
        .init(date: Date().addingTimeInterval(-86400*5), count: 5),
        .init(date: Date().addingTimeInterval(-86400*4), count: 2),
        .init(date: Date().addingTimeInterval(-86400*3), count: 8),
        .init(date: Date().addingTimeInterval(-86400*2), count: 4),
        .init(date: Date().addingTimeInterval(-86400*1), count: 7),
        .init(date: Date(), count: 6),
    ]
    
    return ChartCardView(stats: sampleStats)
        .padding()
        .background(.gray.opacity(0.2))
}
