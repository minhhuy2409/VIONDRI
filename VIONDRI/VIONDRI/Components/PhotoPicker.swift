//
//  PhotoPicker.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Components/PhotoPicker.swift

import SwiftUI
import PhotosUI // GHI CHÚ: Framework để làm việc với thư viện ảnh

struct PhotoPicker: UIViewControllerRepresentable {
    // GHI CHÚ: Binding để trả dữ liệu ảnh về cho view cha.
    @Binding var imageData: Data?

    // Hàm này tạo ra View Controller của UIKit mà chúng ta muốn sử dụng.
    func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration()
        config.filter = .images // Chỉ cho phép chọn ảnh
        config.selectionLimit = 1 // Chỉ cho phép chọn 1 ảnh
        
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = context.coordinator // Gán delegate để nhận kết quả
        return picker
    }
    
    // Hàm này dùng để cập nhật VC khi có thay đổi từ SwiftUI (ở đây không cần).
    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {}
    
    // Hàm này tạo ra Coordinator, là "người phiên dịch" giữa UIKit và SwiftUI.
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    // Lớp Coordinator
    class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let parent: PhotoPicker

        init(_ parent: PhotoPicker) {
            self.parent = parent
        }
        
        // Hàm này được gọi khi người dùng chọn xong ảnh.
        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            picker.dismiss(animated: true) // Đóng cửa sổ chọn ảnh

            guard let provider = results.first?.itemProvider else { return }

            if provider.canLoadObject(ofClass: UIImage.self) {
                provider.loadObject(ofClass: UIImage.self) { image, _ in
                    // Chuyển ảnh đã chọn thành dữ liệu Data và gán lại cho parent.
                    self.parent.imageData = (image as? UIImage)?.jpegData(compressionQuality: 0.8)
                }
            }
        }
    }
}
