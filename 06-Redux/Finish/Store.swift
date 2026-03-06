import Foundation
import Combine

// MARK: - Redux Store (완성)

struct AppState: Equatable {
    var tasks: [TaskItem] = []
    var searchText = ""
    var filterPriority: TaskItem.Priority? = nil
    var isLoading = false
    var error: String? = nil
    
    var filteredTasks: [TaskItem] {
        tasks.filter { task in
            let matchSearch = searchText.isEmpty ||
                task.title.localizedCaseInsensitiveContains(searchText)
            let matchPriority = filterPriority == nil || task.priority == filterPriority
            return matchSearch && matchPriority
        }
    }
}

enum AppAction: Equatable {
    case loadTasks, tasksLoaded([TaskItem])
    case addTask(title: String, priority: TaskItem.Priority), taskAdded(TaskItem)
    case toggleTask(id: UUID), deleteTask(id: UUID)
    case setSearchText(String), setFilter(TaskItem.Priority?)
    case setError(String?)
}

struct Effect { let run: @Sendable () async -> AppAction? }

func appReducer(state: inout AppState, action: AppAction) -> [Effect] {
    switch action {
    case .loadTasks:
        state.isLoading = true
        return [Effect { .tasksLoaded(TaskStorage.shared.loadAll()) }]
    case .tasksLoaded(let tasks):
        state.isLoading = false; state.tasks = tasks; return []
    case .addTask(let title, let priority):
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { state.error = "Empty title"; return [] }
        let task = TaskItem(title: trimmed, priority: priority)
        return [Effect { TaskStorage.shared.add(task); return .taskAdded(task) }]
    case .taskAdded(let task):
        state.tasks.insert(task, at: 0); return []
    case .toggleTask(let id):
        if let i = state.tasks.firstIndex(where: { $0.id == id }) {
            state.tasks[i].isCompleted.toggle()
            let tasks = state.tasks
            return [Effect { TaskStorage.shared.saveAll(tasks); return nil }]
        }; return []
    case .deleteTask(let id):
        state.tasks.removeAll { $0.id == id }
        let tasks = state.tasks
        return [Effect { TaskStorage.shared.saveAll(tasks); return nil }]
    case .setSearchText(let t): state.searchText = t; return []
    case .setFilter(let p): state.filterPriority = p; return []
    case .setError(let m): state.error = m; return []
    }
}

@MainActor
final class Store: ObservableObject {
    @Published private(set) var state: AppState
    private let reducer: (inout AppState, AppAction) -> [Effect]
    
    init(initial: AppState = AppState(),
         reducer: @escaping (inout AppState, AppAction) -> [Effect] = appReducer) {
        self.state = initial; self.reducer = reducer
    }
    
    func send(_ action: AppAction) {
        let effects = reducer(&state, action)
        for effect in effects {
            Task { if let next = await effect.run() { send(next) } }
        }
    }
}
