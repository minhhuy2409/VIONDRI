//
//  ProfileHeaderView.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Components/ProfileHeaderView.swift

import SwiftUI

struct ProfileHeaderView: View {
    // GHI CHÚ: Dùng @AppStorage để đọc dữ liệu đã lưu.
    // Nếu chưa có, nó sẽ dùng giá trị mặc định.
    @AppStorage("username") private var username: String = "Viondri User"
    @AppStorage("userProfileImageData") private var userProfileImageData: Data?
    
    // GHI CHÚ: State để điều khiển việc mở trang chọn ảnh.
    @State private var showingImagePicker = false
    
    var body: some View {
        HStack(spacing: 20) {
            // Phần ảnh đại diện
            ZStack(alignment: .bottomTrailing) {
                // Hiển thị ảnh người dùng hoặc ảnh mặc định
                if let data = userProfileImageData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 80, height: 80)
                        .clipShape(Circle())
                } else {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 80, height: 80)
                        .foregroundColor(.gray.opacity(0.5))
                }
                
                // Nút camera nhỏ để đổi ảnh
                Image(systemName: "camera.circle.fill")
                    .font(.title)
                    .foregroundColor(.secondary)
                    .background(Circle().fill(Color(uiColor: .systemBackground)))
            }
            .onTapGesture {
                // GHI CHÚ: Khi nhấn vào ảnh, mở trang chọn ảnh.
                showingImagePicker = true
            }
            
            // Phần Tên và Chỉnh sửa
            VStack(alignment: .leading, spacing: 4) {
                Text("Xin chào,")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                // GHI CHÚ: Dùng TextField để người dùng có thể sửa tên trực tiếp.
                TextField("Nhập tên của bạn", text: $username)
                    .font(.largeTitle)
                    .fontWeight(.bold)
            }
        }
        // GHI CHÚ: Mở sheet chứa PhotoPicker khi showingImagePicker là true.
        .sheet(isPresented: $showingImagePicker) {
            // PhotoPicker là một View có sẵn của SwiftUI từ iOS 16.
            // Nó xử lý việc chọn ảnh một cách an toàn và dễ dàng.
            PhotoPicker(imageData: $userProfileImageData)
        }
    }
}

#Preview {
    ProfileHeaderView()
        .padding()
}
