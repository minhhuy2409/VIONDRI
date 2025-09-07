//
//  BoardListView.swift
//  VIONDRI
//
//  Created by huy bin on 24/8/25.
//

// VIONdri/Views/BoardListView.swift

import SwiftUI
import SwiftData

struct BoardListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Board.creationDate, order: .reverse) private var boards: [Board]
    
    @State private var showingAddBoardSheet = false
    
    // Cấu hình cho lưới hiển thị các board
    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            // Hiển thị thông báo nếu chưa có board nào
            if boards.isEmpty {
                ContentUnavailableView {
                    Label("Chưa có Board nào", systemImage: "square.on.square.dashed")
                } description: {
                    Text("Nhấn '+' để tạo bảng nháp đầu tiên của bạn.")
                }
                .navigationTitle("My Boards")
                .toolbar { toolbarContent }
                
            } else {
                // Hiển thị danh sách các board dưới dạng lưới
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(boards) { board in
                            NavigationLink {
                                DraftboardView(board: board)
                            } label: {
                                BoardPreviewCard(board: board)
                            }
                            // Thêm context menu để xóa board khi nhấn giữ
                            .contextMenu {
                                Button(role: .destructive) {
                                    deleteBoard(board: board)
                                } label: {
                                    Label("Xóa Board", systemImage: "trash")
                                }
                            }
                        }
                    }
                    .padding()
                }
                .navigationTitle("My Boards")
                .toolbar { toolbarContent }
            }
        }
        .sheet(isPresented: $showingAddBoardSheet) {
            // Sử dụng AddNewItemView đa năng
            AddNewItemView(
                title: "Tạo Board Mới",
                placeholder: "Ví dụ: Ý tưởng môn Văn...",
                onSave: { newName in
                    addBoard(name: newName)
                }
            )
        }
    }
    
    // Tách Toolbar ra một biến riêng để tái sử dụng
    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .navigationBarTrailing) {
            Button(action: { showingAddBoardSheet = true }) {
                Image(systemName: "plus")
            }
        }
    }
    
    // Hàm thêm board mới
    private func addBoard(name: String) {
        guard !name.isEmpty else { return }
        withAnimation {
            let newBoard = Board(name: name)
            modelContext.insert(newBoard)
        }
    }
    
    // Hàm xóa board
    private func deleteBoard(board: Board) {
        withAnimation {
            modelContext.delete(board)
        }
    }
}


// Component con để hiển thị preview của một board
struct BoardPreviewCard: View {
    let board: Board
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(board.name)
                .font(.headline)
                .lineLimit(2)
                .foregroundColor(.primary)
            
            Spacer()
            
            Text("\(board.elements?.count ?? 0) items")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(height: 120)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .secondarySystemGroupedBackground))
        .cornerRadius(12)
    }
}


#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Board.self, DraftElement.self, configurations: config)
    
    let board1 = Board(name: "Học SwiftUI")
    let board2 = Board(name: "Kế hoạch cho chuyến đi Đà Lạt sắp tới")
    container.mainContext.insert(board1)
    container.mainContext.insert(board2)
    
    return BoardListView()
        .modelContainer(container)
}
