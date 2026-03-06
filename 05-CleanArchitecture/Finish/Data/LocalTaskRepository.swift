import Foundation

// MARK: - Repository 구현체 (Data Layer)

final class LocalTaskRepository: TaskRepositoryProtocol {
    private let defaults: UserDefaults
    private let key = "clean_tasks"
    
    init(defaults: UserDefaults = .standard) { self.defaults = defaults }
    
    func fetchAll() async -> [TaskItem] {
        guard let data = defaults.data(forKey: key),
              let tasks = try? JSONDecoder().decode([TaskItem].self, from: data)
        else { return TaskItem.samples }
        return tasks
    }
    
    func save(_ task: TaskItem) async {
        var tasks = await fetchAll(); tasks.insert(task, at: 0); persist(tasks)
    }
    
    func delete(id: UUID) async {
        var tasks = await fetchAll(); tasks.removeAll { $0.id == id }; persist(tasks)
    }
    
    func update(_ task: TaskItem) async {
        var tasks = await fetchAll()
        if let idx = tasks.firstIndex(where: { $0.id == task.id }) { tasks[idx] = task }
        persist(tasks)
    }
    
    private func persist(_ tasks: [TaskItem]) {
        if let data = try? JSONEncoder().encode(tasks) { defaults.set(data, forKey: key) }
    }
}
