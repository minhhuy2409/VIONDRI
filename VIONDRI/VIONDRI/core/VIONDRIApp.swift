//
//  VIONDRIApp.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONdri/App Core/ViondriApp.swift

import SwiftUI
import SwiftData
import AVFoundation

@main
struct ViondriApp: App {
    @State private var themeManager = ThemeManager()
    
    // GHI CHÚ: SỬA LỖI BẰNG CÁCH DÙNG @StateObject
    @StateObject private var spotifyManager = SpotifyManager()

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            TaskItem.self,
            DraftElement.self,
            LocalSong.self,
            UserPlaylist.self,
            Board.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    init() {
        setupAudioSession()
        NotificationManager.shared.requestAuthorization()
    }
    
    var body: some Scene {
            WindowGroup {
                MainTabView()
                    .environmentObject(spotifyManager)
                    .onOpenURL { url in
                        spotifyManager.handleURLCallback(url)
                    }
            }
        }
    }
    private func setupAudioSession() {
        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(.playback, mode: .default, options: [])
            try audioSession.setActive(true)
        } catch {
            print("Lỗi cấu hình audio session: \(error.localizedDescription)")
        }
    }

