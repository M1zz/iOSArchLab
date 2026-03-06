import Foundation

// MARK: - Use Cases (완성)

protocol FilterTasksUseCaseProtocol {
    func execute(tasks: [TaskItem], searchText: String,
                 priority: TaskItem.Priority?) -> [TaskItem]
}

struct FilterTasksUseCase: FilterTasksUseCaseProtocol {
    func execute(tasks: [TaskItem], searchText: String,
                 priority: TaskItem.Priority?) -> [TaskItem] {
        tasks.filter { task in
            let matchSearch = searchText.isEmpty ||
                task.title.localizedCaseInsensitiveContains(searchText)
            let matchPriority = priority == nil || task.priority == priority
            return matchSearch && matchPriority
        }
    }
}

enum TaskError: LocalizedError {
    case emptyTitle, duplicateTitle
    var errorDescription: String? {
        switch self {
        case .emptyTitle: "Title cannot be empty"
        case .duplicateTitle: "A task with this title already exists"
        }
    }
}

protocol AddTaskUseCaseProtocol {
    func execute(title: String, priority: TaskItem.Priority) async throws
}

struct AddTaskUseCase: AddTaskUseCaseProtocol {
    let repository: TaskRepositoryProtocol
    func execute(title: String, priority: TaskItem.Priority) async throws {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { throw TaskError.emptyTitle }
        let existing = await repository.fetchAll()
        guard !existing.contains(where: { $0.title.lowercased() == trimmed.lowercased() })
        else { throw TaskError.duplicateTitle }
        await repository.save(TaskItem(title: trimmed, priority: priority))
    }
}

protocol ToggleTaskUseCaseProtocol {
    func execute(task: TaskItem) async
}

struct ToggleTaskUseCase: ToggleTaskUseCaseProtocol {
    let repository: TaskRepositoryProtocol
    func execute(task: TaskItem) async {
        var updated = task; updated.isCompleted.toggle()
        await repository.update(updated)
    }
}
