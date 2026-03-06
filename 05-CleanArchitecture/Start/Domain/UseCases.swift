import Foundation

// MARK: - Use Cases (Start)

protocol FilterTasksUseCaseProtocol {
    func execute(tasks: [TaskItem], searchText: String,
                 priority: TaskItem.Priority?) -> [TaskItem]
}
// TODO: FilterTasksUseCase 구현

protocol AddTaskUseCaseProtocol {
    func execute(title: String, priority: TaskItem.Priority) async throws
}
// TODO: AddTaskUseCase 구현 (빈 제목 불가, 중복 제목 불가)

protocol ToggleTaskUseCaseProtocol {
    func execute(task: TaskItem) async
}
// TODO: ToggleTaskUseCase 구현
