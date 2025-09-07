// VIONdri/Views/PlaylistListView.swift

import SwiftUI
import SwiftData

struct PlaylistListView: View {
    // MARK: - Properties
    @Environment(\.modelContext) private var modelContext
    
    // SwiftData Queries
    @Query(sort: \UserPlaylist.creationDate, order: .reverse) private var localPlaylists: [UserPlaylist]
    
    // Environment Objects
    @EnvironmentObject var musicPlayer: MusicPlayerManager // Giả sử MusicPlayerManager là ObservableObject
    @EnvironmentObject var spotifyManager: SpotifyManager
    
    // State
    @State private var showingAddPlaylistSheet = false
    
    // MARK: - Body
    var body: some View {
        ZStack(alignment: .bottom) {
            NavigationStack {
                List {
                    // Section cho Spotify
                    Section(header: Text("Spotify")) {
                        if spotifyManager.isConnected {
                            Text("Đã kết nối thành công! ✅")
                                .foregroundColor(.green)
                                .fontWeight(.semibold)
                        } else {
                            Button("Kết nối Spotify") {
                                spotifyManager.connect()
                            }
                            .tint(.green)
                            .fontWeight(.semibold)
                        }
                    }
                    
                    // Section cho playlist trên thiết bị
                    Section(header: Text("Trên thiết bị")) {
                        if localPlaylists.isEmpty {
                            Text("Chưa có playlist nào.")
                                .foregroundColor(.secondary)
                        } else {
                            ForEach(localPlaylists) { playlist in
                                NavigationLink {
                                    PlaylistDetailView(playlist: playlist)
                                } label: {
                                    HStack(spacing: 15) {
                                        Image(systemName: "music.note.list")
                                            .font(.title2)
                                            .foregroundColor(Color.accentColor)
                                        VStack(alignment: .leading) {
                                            Text(playlist.name)
                                            Text("\(playlist.songs?.count ?? 0) bài hát")
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                        }
                                    }
                                    .padding(.vertical, 8)
                                }
                            }
                            .onDelete(perform: deletePlaylist)
                        }
                    }
                }
                .navigationTitle("Playlists")
                .toolbar { toolbarContent }
                .sheet(isPresented: $showingAddPlaylistSheet) {
                    AddNewItemView(
                        title: "Tạo Playlist Mới",
                        placeholder: "Ví dụ: Lofi buổi sáng...",
                        onSave: { newName in
                            addPlaylist(name: newName)
                        }
                    )
                }
            }
            
            // Mini player cho nhạc MP3
            if musicPlayer.currentSong != nil {
                MiniPlayerView()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .animation(.spring(response: 0.5, dampingFraction: 0.8), value: musicPlayer.currentSong?.id)
            }
        }
    }
    
    // MARK: - Views
    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            Button(action: {
                showingAddPlaylistSheet = true
            }) {
                Label("Thêm Playlist MP3", systemImage: "plus")
            }
        }
    }
    
    // MARK: - Methods
    private func addPlaylist(name: String) {
        guard !name.isEmpty else { return }
        withAnimation {
            let newPlaylist = UserPlaylist(name: name)
            modelContext.insert(newPlaylist)
        }
    }
    
    private func deletePlaylist(at offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                let playlistToDelete = localPlaylists[index]
                modelContext.delete(playlistToDelete)
            }
        }
    }
}

#Preview {
    // Dùng do-catch để cấu trúc rõ ràng và an toàn
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: UserPlaylist.self, configurations: config)
        
        let samplePlaylist = UserPlaylist(name: "Lofi Chill")
        container.mainContext.insert(samplePlaylist)
        
        // Trả về View chính
        return PlaylistListView()
            .modelContainer(container)
            .environmentObject(MusicPlayerManager())
            .environmentObject(SpotifyManager())
    } catch {
        return Text("Failed to create preview: \(error.localizedDescription)")
    }
}
