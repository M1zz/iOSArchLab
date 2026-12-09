import Foundation
import Combine

// MARK: - ViewModel (Start)
// Coordinator 패턴에서는 ViewModel이 화면 전환을 몰라도 됩니다

@MainActor
final class TaskListViewModel: ObservableObject {
    @Published var tasks: [TaskItem] = []
    @Published var filteredTasks: [TaskItem] = []
    @Published var searchText = ""
    private let storage = TaskStorage.shared

    init() {
        tasks = storage.loadAll()
        filteredTasks = tasks
    }

    func toggleTask(_ task: TaskItem) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[idx].isCompleted.toggle()
        storage.saveAll(tasks)
        filteredTasks = tasks
    }
}
