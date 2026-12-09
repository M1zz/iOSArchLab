import Foundation

// MARK: - Singleton Pattern
// Shared storage used by all architectures

final class TaskStorage {
    static let shared = TaskStorage()
    private init() {}

    private let key = "archlab_tasks"
    private let defaults = UserDefaults.standard

    func loadAll() -> [TaskItem] {
        guard let data = defaults.data(forKey: key),
              let tasks = try? JSONDecoder().decode([TaskItem].self, from: data)
        else { return TaskItem.samples }
        return tasks
    }

    func saveAll(_ tasks: [TaskItem]) {
        if let data = try? JSONEncoder().encode(tasks) {
            defaults.set(data, forKey: key)
        }
    }

    func add(_ task: TaskItem) {
        var tasks = loadAll(); tasks.insert(task, at: 0); saveAll(tasks)
    }

    func update(_ task: TaskItem) {
        var tasks = loadAll()
        if let idx = tasks.firstIndex(where: { $0.id == task.id }) { tasks[idx] = task }
        saveAll(tasks)
    }

    func delete(id: UUID) {
        var tasks = loadAll(); tasks.removeAll { $0.id == id }; saveAll(tasks)
    }
}
