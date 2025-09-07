// VIONdri/Views/Subviews/Music/PlaylistDetailView.swift

import SwiftUI
import AVFoundation
import SwiftData

struct PlaylistDetailView: View {
    @Bindable var playlist: UserPlaylist
    
    @Environment(\.modelContext) private var modelContext
    @Environment(MusicPlayerManager.self) private var musicPlayer
    
    @State private var showingDocumentPicker = false
    @State private var pickedURLs: [URL] = []
    
    var body: some View {
        playlistContent
            .navigationTitle(playlist.name)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingDocumentPicker = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingDocumentPicker) {
                DocumentPicker { urls in
                    self.pickedURLs = urls
                }
            }
            .onChange(of: pickedURLs) { newValue in
                guard !newValue.isEmpty else { return }
                
                // Bây giờ `Task` đã được hiểu đúng là tác vụ nền của Swift
                Task {
                    await handlePickedDocuments(urls: newValue)
                    await MainActor.run {
                        pickedURLs = []
                    }
                }
            }
    }
    
    @ViewBuilder
    private var playlistContent: some View {
        if let songs = playlist.songs, !songs.isEmpty {
            List {
                ForEach(songs.indices, id: \.self) { index in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(songs[index].title)
                                .foregroundColor(.primary)
                            Text(songs[index].artist)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        if musicPlayer.currentSong?.id == songs[index].id && musicPlayer.isPlaying {
                            Image(systemName: "waveform")
                                .foregroundColor(Color.accentColor)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        musicPlayer.startPlaylist(playlist, at: index)
                    }
                }
                .onDelete(perform: deleteSong)
            }
        } else {
            ContentUnavailableView("Playlist trống", systemImage: "music.note.list", description: Text("Nhấn '+' để thêm bài hát đầu tiên."))
        }
    }
    
    private func handlePickedDocuments(urls: [URL]) async {
        for url in urls {
            let securityScoped = url.startAccessingSecurityScopedResource()
            defer {
                if securityScoped {
                    url.stopAccessingSecurityScopedResource()
                }
            }
            let destinationURL = getDocumentsDirectory().appendingPathComponent(url.lastPathComponent)
            do {
                if FileManager.default.fileExists(atPath: destinationURL.path) {
                    try FileManager.default.removeItem(at: destinationURL)
                }
                try FileManager.default.copyItem(at: url, to: destinationURL)
                
                let asset = AVURLAsset(url: destinationURL)
                let metadata = try await asset.load(.metadata)
                
                let title = getMetadata(for: .commonKeyTitle, from: metadata) ?? url.deletingPathExtension().lastPathComponent
                let artist = getMetadata(for: .commonKeyArtist, from: metadata) ?? "Nghệ sĩ không xác định"
                let artworkData = getMetadata(for: .commonKeyArtwork, from: metadata, asData: true)
                
                let newSong = LocalSong(title: title, artist: artist, filename: url.lastPathComponent)
                newSong.albumArtData = artworkData
                
                await MainActor.run {
                    newSong.playlist = playlist
                    playlist.songs?.append(newSong)
                }
            } catch {
                print("Lỗi copy hoặc đọc metadata file: \(error)")
            }
        }
    }
    
    private func getDocumentsDirectory() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    private func getMetadata(for key: AVMetadataKey, from metadata: [AVMetadataItem]) -> String? {
        return metadata.first(where: { $0.commonKey == key })?.stringValue
    }

    private func getMetadata(for key: AVMetadataKey, from metadata: [AVMetadataItem], asData: Bool) -> Data? {
        return metadata.first(where: { $0.commonKey == key })?.dataValue
    }

    private func deleteSong(at offsets: IndexSet) {
        guard var songs = playlist.songs else { return }
        var songsToDelete: [LocalSong] = []
        for index in offsets {
            songsToDelete.append(songs[index])
        }
        
        songs.remove(atOffsets: offsets)
        playlist.songs = songs
        
        for song in songsToDelete {
            let fileURL = getDocumentsDirectory().appendingPathComponent(song.filename)
            try? FileManager.default.removeItem(at: fileURL)
            modelContext.delete(song)
        }
    }
}


#Preview {
    // Để preview hoạt động, chúng ta cần tạo một playlist mẫu
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: UserPlaylist.self, configurations: config)
    let samplePlaylist = UserPlaylist(name: "Test Playlist")

    return NavigationStack {
        PlaylistDetailView(playlist: samplePlaylist)
            .modelContainer(container)
            .environment(MusicPlayerManager())
    }
}
