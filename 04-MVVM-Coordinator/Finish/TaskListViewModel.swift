import Foundation
import Combine

@MainActor
final class TaskListViewModel: ObservableObject {
    @Published var tasks: [TaskItem] = []
    @Published var filteredTasks: [TaskItem] = []
    @Published var searchText = ""
    private var cancellables = Set<AnyCancellable>()
    private let storage = TaskStorage.shared

    init() {
        tasks = storage.loadAll()
        $tasks.combineLatest($searchText)
            .map { tasks, search in
                search.isEmpty ? tasks : tasks.filter {
                    $0.title.localizedCaseInsensitiveContains(search)
                }
            }
            .assign(to: &$filteredTasks)
    }

    func toggleTask(_ task: TaskItem) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[idx].isCompleted.toggle()
        storage.saveAll(tasks)
    }

    func deleteTask(_ task: TaskItem) {
        tasks.removeAll { $0.id == task.id }
        storage.saveAll(tasks)
    }

    func addTask(title: String, priority: TaskItem.Priority = .medium) {
        let task = TaskItem(title: title, priority: priority)
        tasks.insert(task, at: 0)
        storage.saveAll(tasks)
    }
}
