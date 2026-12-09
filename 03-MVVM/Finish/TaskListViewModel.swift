import Foundation
import Combine

// MARK: - MVVM ViewModel (완성)

@MainActor
protocol TaskCommand {
    func execute()
    func undo()
}

@MainActor
final class TaskListViewModel: ObservableObject {
    @Published var tasks: [TaskItem] = []
    @Published var searchText = ""
    @Published var filterPriority: TaskItem.Priority? = nil
    @Published var filteredTasks: [TaskItem] = []
    @Published var showAddSheet = false
    
    private var commandHistory: [any TaskCommand] = []
    private var cancellables = Set<AnyCancellable>()
    private let storage = TaskStorage.shared
    
    init() {
        tasks = storage.loadAll()
        setupFilterPipeline()
    }
    
    private func setupFilterPipeline() {
        $tasks.combineLatest($searchText, $filterPriority)
            .map { tasks, search, priority in
                tasks.filter { task in
                    let matchSearch = search.isEmpty ||
                        task.title.localizedCaseInsensitiveContains(search)
                    let matchPriority = priority == nil || task.priority == priority
                    return matchSearch && matchPriority
                }
            }
            .assign(to: &$filteredTasks)
    }
    
    func addTask(title: String, priority: TaskItem.Priority = .medium) {
        let task = TaskItem(title: title, priority: priority)
        tasks.insert(task, at: 0)
        storage.saveAll(tasks)
    }
    
    func toggleTask(_ task: TaskItem) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        let cmd = ToggleCommand(viewModel: self, index: idx)
        cmd.execute()
        commandHistory.append(cmd)
    }
    
    func deleteTask(_ task: TaskItem) {
        guard let idx = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        let cmd = DeleteCommand(viewModel: self, index: idx, task: task)
        cmd.execute()
        commandHistory.append(cmd)
    }
    
    func undo() {
        guard let last = commandHistory.popLast() else { return }
        last.undo()
    }
    
    var canUndo: Bool { !commandHistory.isEmpty }
    
    final class ToggleCommand: TaskCommand {
        let vm: TaskListViewModel; let index: Int
        init(viewModel: TaskListViewModel, index: Int) { self.vm = viewModel; self.index = index }
        func execute() { vm.tasks[index].isCompleted.toggle(); vm.storage.saveAll(vm.tasks) }
        func undo() { execute() }
    }
    
    final class DeleteCommand: TaskCommand {
        let vm: TaskListViewModel; let index: Int; let task: TaskItem
        init(viewModel: TaskListViewModel, index: Int, task: TaskItem) {
            self.vm = viewModel; self.index = index; self.task = task
        }
        func execute() { vm.tasks.remove(at: index); vm.storage.saveAll(vm.tasks) }
        func undo() { vm.tasks.insert(task, at: min(index, vm.tasks.count)); vm.storage.saveAll(vm.tasks) }
    }
}
