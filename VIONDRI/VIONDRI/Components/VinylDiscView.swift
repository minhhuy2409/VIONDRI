//
//  VinylDiscView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Components/VinylDiscView.swift (PHIÊN BẢN ĐÃ SỬA LỖI)

// VIONDRI/Components/VinylDiscView.swift

import SwiftUI

struct VinylDiscView: View {
    @Binding var isPlaying: Bool
    
    // GHI CHÚ: THAY ĐỔI LỚN Ở ĐÂY
    // Thay thế 'let albumArtName: String' bằng 'let albumArt: Data?'
    // 'Data?' có nghĩa là dữ liệu ảnh, có thể có hoặc không (optional).
    let albumArt: Data?
    
    @State private var rotationAngle: Double = 0.0

    var body: some View {
        ZStack {
            // Lớp 1 & 2: Đĩa vinyl và viền (giữ nguyên)
            Circle().fill(.black).shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 10)
            Circle().strokeBorder(.white.opacity(0.1), lineWidth: 1).padding(10)
            
            // Lớp 3: Nhãn đĩa (giữ nguyên)
            Circle().fill(.gray.opacity(0.5)).frame(width: 150, height: 150)
            
            // GHI CHÚ: THAY ĐỔI LỚN Ở ĐÂY
            // Lớp 4: Ảnh bìa album
            // Kiểm tra xem có dữ liệu ảnh (albumArt) không.
            if let data = albumArt, let uiImage = UIImage(data: data) {
                // Nếu có, hiển thị ảnh đó.
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill) // Dùng .fill để ảnh lấp đầy vòng tròn
                    .frame(width: 120, height: 120)
                    .clipShape(Circle())
            } else {
                // Nếu không có, hiển thị một icon mặc định.
                Image(systemName: "music.note")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 70, height: 70) // Kích thước nhỏ hơn cho icon
                    .foregroundColor(.white.opacity(0.8))
            }

            // Lớp 5: Lỗ tâm đĩa (giữ nguyên)
            Circle().fill(.black).frame(width: 20, height: 20)
        }
        .frame(width: 300, height: 300)
        .rotationEffect(.degrees(rotationAngle))
        .onChange(of: isPlaying) { _, newValue in
            // GHI CHÚ: Hàm xoay đã được sửa ở lần trước, giờ chỉ cần đảm bảo nó hoạt động
            // bằng cách sử dụng một animation đơn giản hơn và hiệu quả hơn.
            if newValue {
                startRotation()
            } else {
                stopRotation()
            }
        }
    }
    
    private func startRotation() {
        withAnimation(.linear(duration: 10).repeatForever(autoreverses: false)) {
            rotationAngle += 360
        }
    }
    
    private func stopRotation() {
        // Lấy giá trị góc xoay hiện tại của layer đang hiển thị
        // và dừng animation một cách mượt mà.
        let currentAngle = self.rotationAngle
        self.rotationAngle = currentAngle
        withAnimation(nil) {
             self.rotationAngle = currentAngle
        }
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var playing = true
        // Tạo một ảnh mẫu để test preview
        let sampleImageData = UIImage(systemName: "moon.stars.fill")?.pngData()
        
        var body: some View {
            ZStack {
                LinearGradient(colors: [.purple.opacity(0.5), .black], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                
                VStack(spacing: 40) {
                    // Test với ảnh có sẵn
                    VinylDiscView(isPlaying: $playing, albumArt: sampleImageData)
                    
                    // Test với ảnh nil (mặc định)
                    // VinylDiscView(isPlaying: $playing, albumArt: nil)
                    
                    Toggle("Play", isOn: $playing).padding().foregroundColor(.white).tint(.purple)
                }
            }
        }
    }
    return PreviewWrapper()
}
