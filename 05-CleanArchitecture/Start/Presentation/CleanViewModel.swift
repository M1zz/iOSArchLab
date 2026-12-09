import Foundation
import Combine

// MARK: - Clean Architecture ViewModel (Start)
// Presentation 레이어: UseCase를 호출하여 비즈니스 로직 실행

@MainActor
final class CleanViewModel: ObservableObject {
    @Published var tasks: [TaskItem] = []
    @Published var filteredTasks: [TaskItem] = []
    @Published var searchText = ""

    // TODO: UseCase를 주입받아 사용하세요
    // private let addTaskUseCase: AddTaskUseCaseProtocol
    // private let toggleTaskUseCase: ToggleTaskUseCaseProtocol
    // private let filterUseCase: FilterTasksUseCaseProtocol

    init() {
        // TODO: repository → useCase 조립
    }

    func loadTasks() {
        // TODO: repository.fetchAll() 호출
    }

    func addTask(title: String, priority: TaskItem.Priority) {
        // TODO: addTaskUseCase.execute() 호출
    }

    func toggleTask(_ task: TaskItem) {
        // TODO: toggleTaskUseCase.execute() 호출
    }
}
