//
//  MiniPlayerView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Components/MiniPlayerView.swift

import SwiftUI

struct MiniPlayerView: View {
    @Environment(MusicPlayerManager.self) private var musicPlayer
    @State private var showingPlayer = false
    
    var body: some View {
        HStack(spacing: 15) {
            if let song = musicPlayer.currentSong {
                // Hiển thị ảnh bìa nhỏ
                if let data = song.albumArtData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 48, height: 48)
                        .cornerRadius(6)
                } else {
                    Image(systemName: "music.note")
                        .resizable()
                        .padding(10)
                        .frame(width: 48, height: 48)
                        .background(Color.gray.opacity(0.3))
                        .cornerRadius(6)
                }
                
                Text(song.title)
                    .lineLimit(1)
                
                Spacer()
                
                Button(action: { musicPlayer.playPause() }) {
                    Image(systemName: musicPlayer.isPlaying ? "pause.fill" : "play.fill")
                        .font(.title2)
                }
                Button(action: { musicPlayer.nextSong() }) {
                    Image(systemName: "forward.fill")
                        .font(.title2)
                }
            }
        }
        .padding(12)
        .background(.thinMaterial) // Hiệu ứng mờ nền đẹp mắt
        .cornerRadius(12)
        .padding(.horizontal)
        .padding(.bottom, 5) // Một chút đệm ở dưới
        .onTapGesture {
            showingPlayer = true
        }
        .sheet(isPresented: $showingPlayer) {
            NavigationStack {
                MusicPlayerView()
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button("Done") {
                                showingPlayer = false
                            }
                        }
                    }
            }
        }
    }
}
