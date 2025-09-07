//
//  MusicManager.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/State & Managers/MusicPlayerManager.swift (PHIÊN BẢN HOÀN CHỈNH)

// VIONDRI/State & Managers/MusicPlayerManager.swift (PHIÊN BẢN NÂNG CẤP)

import Foundation
import AVFoundation
import Combine // GHI CHÚ: Import Combine để sử dụng Timer

class MusicPlayerManager: NSObject, ObservableObject, AVAudioPlayerDelegate {

    // MARK: - Properties
    private var audioPlayer: AVAudioPlayer?
    
    private var currentPlaylist: [LocalSong] = []
    private var currentIndex: Int = 0
    
    // GHI CHÚ: Các thuộc tính này sẽ được View theo dõi
    var currentSong: LocalSong?
    var isPlaying: Bool = false
    
    // GHI CHÚ: Thuộc tính mới để theo dõi thời gian
    var playbackTime: TimeInterval = 0
    var totalTime: TimeInterval = 0
    private var timer: AnyCancellable? // Timer để cập nhật UI mỗi giây
    
    // MARK: - Initialization
    override init() {
        super.init()
    }
    
    // MARK: - Public Control Methods
    func startPlaylist(_ playlist: UserPlaylist, at index: Int) {
        guard let songs = playlist.songs, !songs.isEmpty else {
            print("Playlist rỗng hoặc không có bài hát.")
            return
        }
        
        self.currentPlaylist = songs
        self.currentIndex = index
        
        playSong(at: index)
    }
    
    func playPause() {
        guard audioPlayer != nil else { return }
        
        if isPlaying {
            audioPlayer?.pause()
            stopTimer()
        } else {
            audioPlayer?.play()
            startTimer()
        }
        isPlaying.toggle()
    }
    
    func nextSong() {
        guard !currentPlaylist.isEmpty else { return }
        let nextIndex = (currentIndex + 1) % currentPlaylist.count
        self.currentIndex = nextIndex
        playSong(at: nextIndex)
    }
    
    func previousSong() {
        guard !currentPlaylist.isEmpty else { return }
        var prevIndex = currentIndex - 1
        if prevIndex < 0 {
            prevIndex = currentPlaylist.count - 1
        }
        self.currentIndex = prevIndex
        playSong(at: prevIndex)
    }
    
    // GHI CHÚ: Hàm mới để tua nhạc
    func seek(to time: TimeInterval) {
        audioPlayer?.currentTime = time
    }
    
    // MARK: - Private Helper Methods
    private func playSong(at index: Int) {
        guard index >= 0 && index < currentPlaylist.count else { return }
        
        self.currentSong = currentPlaylist[index]
        guard let song = self.currentSong else { return }
        
        let fileURL = getDocumentsDirectory().appendingPathComponent(song.filename)
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: fileURL)
            audioPlayer?.delegate = self
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
            
            isPlaying = true
            totalTime = audioPlayer?.duration ?? 0
            startTimer()
            
        } catch {
            print("Lỗi khi nạp bài hát: \(error.localizedDescription)")
            resetPlayer()
        }
    }
    
    private func startTimer() {
        // Hủy timer cũ nếu đang chạy
        timer?.cancel()
        // Tạo một timer mới, chạy mỗi 0.5 giây
        timer = Timer.publish(every: 0.5, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self, self.isPlaying else { return }
                self.playbackTime = self.audioPlayer?.currentTime ?? 0
            }
    }
    
    private func stopTimer() {
        timer?.cancel()
    }
    
    private func resetPlayer() {
        stopTimer()
        audioPlayer = nil
        isPlaying = false
        currentSong = nil
        playbackTime = 0
        totalTime = 0
    }
    
    private func getDocumentsDirectory() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    // MARK: - AVAudioPlayerDelegate
    // GHI CHÚ: Hàm này được gọi tự động khi bài hát kết thúc
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        if flag {
            print("Bài hát kết thúc, tự động chuyển bài tiếp theo.")
            nextSong()
        } else {
            // Có thể xử lý trường hợp phát bị lỗi ở đây
            isPlaying = false
            stopTimer()
        }
    }
}
