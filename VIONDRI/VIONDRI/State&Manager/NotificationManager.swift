//
//  NotificationManager.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONdri/State & Managers/NotificationManager.swift

import Foundation
import UserNotifications

class NotificationManager {
    
    // Tạo một instance duy nhất (singleton) để có thể truy cập từ bất cứ đâu
    static let shared = NotificationManager()
    private init() {} // Ngăn không cho tạo thêm instance khác
    
    // 1. Hàm xin quyền gửi thông báo
    func requestAuthorization() {
        let options: UNAuthorizationOptions = [.alert, .sound, .badge]
        UNUserNotificationCenter.current().requestAuthorization(options: options) { granted, error in
            if let error = error {
                print("Lỗi xin quyền thông báo: \(error.localizedDescription)")
            } else if granted {
                print("Quyền thông báo đã được cấp.")
            } else {
                print("Quyền thông báo đã bị từ chối.")
            }
        }
    }
    
    // 2. Hàm lên lịch thông báo cho một TaskItem
    func scheduleNotification(for task: TaskItem) {
        // Hủy thông báo cũ của task này đi trước khi tạo cái mới (để xử lý việc sửa deadline)
        cancelNotification(for: task)
        
        guard !task.isCompleted else { return } // Không nhắc task đã hoàn thành
        
        let content = UNMutableNotificationContent()
        content.title = "Đừng quên nhé! Deadline sắp tới 🗓️"
        content.body = "Công việc '\(task.title)' của bạn sắp đến hạn."
        content.sound = .default
        
        // Tạo trigger: thông báo sẽ được gửi trước deadline 1 ngày (86400 giây)
        let triggerDate = task.dueDate.addingTimeInterval(-86400)
        
        // Đảm bảo ngày trigger vẫn còn trong tương lai
        guard triggerDate > Date() else {
            print("Không lên lịch thông báo vì deadline đã qua hoặc quá gần.")
            return
        }
        
        let triggerComponents = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute, .second], from: triggerDate)
        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerComponents, repeats: false)
        
        // Tạo request với một ID duy nhất là ID của task
        let request = UNNotificationRequest(identifier: task.id, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Lỗi lên lịch thông báo: \(error.localizedDescription)")
            } else {
                print("Đã lên lịch thông báo thành công cho task: \(task.title) vào lúc \(triggerDate)")
            }
        }
    }
    
    // 3. Hàm hủy thông báo cho một TaskItem
    func cancelNotification(for task: TaskItem) {
        // ID của thông báo chính là ID của task
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [task.id])
        print("Đã hủy thông báo (nếu có) cho task: \(task.title)")
    }
}
