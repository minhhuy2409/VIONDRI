//
//  ContentView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/App Core/MainTabView.swift

import SwiftUI
import SwiftData

struct MainTabView: View {
    @Environment(ThemeManager.self) private var themeManager
    
    // GHI CHÚ: THAY ĐỔI LỚN Ở ĐÂY
    // Thay thế @StateObject bằng @State.
    // Đây là cách làm đúng để tạo và quản lý một instance của class @Observable.
    @State private var musicPlayer = MusicPlayerManager()
    
    var body: some View {
        TabView {
            // Tab 1: Planner (Giữ nguyên)
            PlannerView()
                .tabItem { Label("Planner", systemImage: "calendar.day.timeline.left") }
                .tag(0)

            // Tab 2: Draftboard (Giữ nguyên)
            BoardListView()
                .tabItem { Label("Draftboard", systemImage: "square.grid.2x2.fill") } // Đổi icon
                .tag(1)
            // Tab 3: Music (Giữ nguyên)
            PlaylistListView()
                .tabItem { Label("Music", systemImage: "music.note.list") }
                .tag(2)

            // Tab 4: Profile (Giữ nguyên)
            ProfileView()
                .tabItem { Label("Profile", systemImage: "person.crop.circle") }
                .tag(3)
        }
        // GHI CHÚ: Dòng này bây giờ đã hoàn toàn chính xác vì nó tương thích với @State và @Observable.
        .environment(musicPlayer)
        .tint(themeManager.currentTheme.primaryColor)
    }
}

#Preview {
    // Gói gọn logic chuẩn bị vào một khối do-catch cho an toàn
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: TaskItem.self, DraftElement.self, UserPlaylist.self, LocalSong.self, configurations: config)
        
        // Chèn dữ liệu mẫu
        container.mainContext.insert(TaskData.sampleTasks[0])
        
        // Trả về View sau khi đã chuẩn bị xong
        return MainTabView()
            .modelContainer(container)
            .environment(ThemeManager())
    } catch {
        // Nếu có lỗi, trả về một Text báo lỗi
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}
