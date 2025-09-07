//
//  DocumentPicker.swift
//  VIONDRI
//
//  Created by huy bin on 10/8/25.
//

// VIONDRI/Components/DocumentPicker.swift

import SwiftUI
import UniformTypeIdentifiers // GHI CHÚ: Để định nghĩa loại file (VD: .audio)

struct DocumentPicker: UIViewControllerRepresentable {
    // GHI CHÚ: Một closure (hàm) để trả về các URL của file đã chọn.
    var onDocumentsPicked: ([URL]) -> Void

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        // GHI CHÚ: Cho phép chọn các file âm thanh.
        // allowMultipleSelection = true để người dùng có thể chọn nhiều bài hát cùng lúc.
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [UTType.audio], asCopy: true)
        picker.allowsMultipleSelection = true
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIDocumentPickerDelegate {
        let parent: DocumentPicker
        
        init(_ parent: DocumentPicker) {
            self.parent = parent
        }
        
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            // GHI CHÚ: Khi người dùng chọn xong, gọi closure và truyền các URL về.
            parent.onDocumentsPicked(urls)
        }
    }
}
