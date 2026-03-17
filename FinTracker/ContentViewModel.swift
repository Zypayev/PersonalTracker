import SwiftUI
import Combine

struct TaskItem: Identifiable {
    let id = UUID()
    var title: String
    var done: Bool = false
}

@MainActor
class ContentViewModel: ObservableObject {
    @Published var tasks: [TaskItem] = []
    @Published var isLoading = false
    
    // Derived property for the progress bar
    var completionPercentage: Double {
        guard !tasks.isEmpty else { return 0 }
        let completedCount = tasks.filter { $0.done }.count
        return Double(completedCount) / Double(tasks.count)
    }
    
    func addTask() async {
        isLoading = true
        // Simulate network/db delay
        try? await Task.sleep(for: .seconds(0.6))
        
        withAnimation(.spring()) {
            tasks.append(TaskItem(title: "New Task \(tasks.count + 1)"))
            isLoading = false
        }
    }
    
    func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }
}
