import Foundation

// MARK: - MVP Presenter (완성)

// ---- Strategy 패턴 ----

protocol TaskSortStrategy {
    func sort(_ tasks: [TaskItem]) -> [TaskItem]
}

struct DateSortStrategy: TaskSortStrategy {
    func sort(_ tasks: [TaskItem]) -> [TaskItem] {
        tasks.sorted { $0.createdAt > $1.createdAt }
    }
}

struct PrioritySortStrategy: TaskSortStrategy {
    func sort(_ tasks: [TaskItem]) -> [TaskItem] {
        tasks.sorted { $0.priority > $1.priority }
    }
}

struct CompletionSortStrategy: TaskSortStrategy {
    func sort(_ tasks: [TaskItem]) -> [TaskItem] {
        tasks.sorted { !$0.isCompleted && $1.isCompleted }
    }
}

// ---- Presenter ----

final class TaskListPresenter {
    weak var view: TaskListViewProtocol?
    private var tasks: [TaskItem] = []
    private var sortStrategy: TaskSortStrategy
    private let storage = TaskStorage.shared
    
    init(sortStrategy: TaskSortStrategy = DateSortStrategy()) {
        self.sortStrategy = sortStrategy
    }
    
    func viewDidLoad() {
        tasks = storage.loadAll()
        refreshView()
    }
    
    func didTapAdd() { view?.showAddTaskDialog() }
    
    func didAddTask(title: String) {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else {
            view?.showError("Title cannot be empty"); return
        }
        let task = TaskItem(title: title)
        tasks.insert(task, at: 0)
        storage.saveAll(tasks)
        refreshView()
    }
    
    func didToggleTask(at index: Int) {
        guard index < tasks.count else { return }
        tasks[index].isCompleted.toggle()
        storage.saveAll(tasks)
        refreshView()
    }
    
    func didDeleteTask(at index: Int) {
        guard index < tasks.count else { return }
        tasks.remove(at: index)
        storage.saveAll(tasks)
        refreshView()
    }
    
    func didChangeSortStrategy(_ strategy: TaskSortStrategy) {
        self.sortStrategy = strategy
        refreshView()
    }
    
    private func refreshView() {
        view?.showTasks(sortStrategy.sort(tasks))
    }
}
