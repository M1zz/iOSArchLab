import Foundation
import Combine

// MARK: - Clean Architecture ViewModel (Finish)

@MainActor
final class CleanViewModel: ObservableObject {
    @Published var tasks: [TaskItem] = []
    @Published var filteredTasks: [TaskItem] = []
    @Published var searchText = ""
    @Published var filterPriority: TaskItem.Priority? = nil
    @Published var error: String? = nil

    private let addTaskUseCase: AddTaskUseCaseProtocol
    private let toggleTaskUseCase: ToggleTaskUseCaseProtocol
    private let filterUseCase: FilterTasksUseCaseProtocol
    private let repository: TaskRepositoryProtocol
    private var cancellables = Set<AnyCancellable>()

    init(repository: TaskRepositoryProtocol = LocalTaskRepository()) {
        self.repository = repository
        self.addTaskUseCase = AddTaskUseCase(repository: repository)
        self.toggleTaskUseCase = ToggleTaskUseCase(repository: repository)
        self.filterUseCase = FilterTasksUseCase()

        $tasks.combineLatest($searchText, $filterPriority)
            .map { [filterUseCase] tasks, search, priority in
                filterUseCase.execute(tasks: tasks, searchText: search, priority: priority)
            }
            .assign(to: &$filteredTasks)
    }

    func loadTasks() {
        Task {
            tasks = await repository.fetchAll()
        }
    }

    func addTask(title: String, priority: TaskItem.Priority) {
        Task {
            do {
                try await addTaskUseCase.execute(title: title, priority: priority)
                tasks = await repository.fetchAll()
            } catch {
                self.error = error.localizedDescription
            }
        }
    }

    func toggleTask(_ task: TaskItem) {
        Task {
            await toggleTaskUseCase.execute(task: task)
            tasks = await repository.fetchAll()
        }
    }

    func deleteTask(_ task: TaskItem) {
        Task {
            await repository.delete(id: task.id)
            tasks = await repository.fetchAll()
        }
    }
}
