//
//  MusicPlayerView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Views/Subviews/Music/MusicPlayerView.swift

import SwiftUI

struct MusicPlayerView: View {
    @EnvironmentObject var musicPlayer: MusicPlayerManager

    @State private var isSeeking = false
    @State private var seekValue: TimeInterval = 0
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.purple.opacity(0.6), .black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            if let song = musicPlayer.currentSong {
                VStack(spacing: 30) {
                    Spacer()
                    
                    // GHI CHÚ: ĐÃ SỬA LỖI Ở ĐÂY
                    VinylDiscView(
                        isPlaying: $musicPlayer.isPlaying, // Giờ có thể dùng $ trực tiếp
                        albumArt: song.albumArtData
                    )
                    VStack(spacing: 8) {
                        Text(song.title)
                            .font(.largeTitle).fontWeight(.bold)
                            .lineLimit(1).minimumScaleFactor(0.7)
                        
                        Text(song.artist)
                            .font(.title3).foregroundColor(.gray)
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal)
                    
                    VStack(spacing: 4) {
                        Slider(
                            value: $seekValue,
                            in: 0...musicPlayer.totalTime,
                            onEditingChanged: { editing in
                                isSeeking = editing
                                if !editing {
                                    musicPlayer.seek(to: seekValue)
                                }
                            }
                        )
                        .tint(.white)
                        
                        HStack {
                            Text(formatTime(musicPlayer.playbackTime))
                            Spacer()
                            Text(formatTime(musicPlayer.totalTime))
                        }
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                    }
                    .padding(.horizontal, 30)
                    
                    
                    HStack(spacing: 50) {
                        Button(action: { musicPlayer.previousSong() }) {
                            Image(systemName: "backward.fill")
                        }
                        
                        Button(action: { musicPlayer.playPause() }) {
                            Image(systemName: musicPlayer.isPlaying ? "pause.fill" : "play.fill")
                                .font(.system(size: 60))
                        }
                        
                        Button(action: { musicPlayer.nextSong() }) {
                            Image(systemName: "forward.fill")
                        }
                    }
                    .font(.system(size: 40))
                    .foregroundColor(.white)
                    
                    Spacer()
                }
                .padding()
                .onChange(of: musicPlayer.playbackTime) { _, newTime in
                    if !isSeeking {
                        seekValue = newTime
                    }
                }
                
            } else {
                ContentUnavailableView("Chọn một bài hát để phát", systemImage: "music.note")
            }
        }
        .navigationTitle("Đang phát")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}


#Preview {
    let playerManager = MusicPlayerManager()
    let sampleSong = LocalSong(title: "Preview Song That Is Very Long To Test Text Truncation", artist: "SwiftUI", filename: "")
    playerManager.currentSong = sampleSong
    playerManager.isPlaying = true
    playerManager.totalTime = 225
    playerManager.playbackTime = 75
    
    return NavigationStack {
        MusicPlayerView()
            .environment(playerManager)
    }
}
