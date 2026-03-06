import Foundation

// 1. Adapter
struct ExternalTaskDTO: Decodable {
    let task_id: String; let task_name: String; let is_done: Int; let prio: String
}

struct TaskAdapter {
    static func toDomain(_ dto: ExternalTaskDTO) -> TaskItem {
        let p: TaskItem.Priority = dto.prio == "H" ? .high : dto.prio == "M" ? .medium : .low
        return TaskItem(id: UUID(uuidString: dto.task_id) ?? UUID(),
                       title: dto.task_name, isCompleted: dto.is_done == 1, priority: p)
    }
}

// 2. Decorator
final class LoggingTaskRepository: TaskRepositoryProtocol {
    private let wrapped: TaskRepositoryProtocol
    init(wrapping r: TaskRepositoryProtocol) { self.wrapped = r }
    func fetchAll() async -> [TaskItem] { print("[LOG] fetch"); return await wrapped.fetchAll() }
    func save(_ t: TaskItem) async { print("[LOG] save \(t.title)"); await wrapped.save(t) }
    func delete(id: UUID) async { print("[LOG] delete \(id)"); await wrapped.delete(id: id) }
    func update(_ t: TaskItem) async { print("[LOG] update \(t.title)"); await wrapped.update(t) }
}

// 3. Facade
final class TaskServiceFacade {
    private let repo: TaskRepositoryProtocol
    init(repo: TaskRepositoryProtocol) { self.repo = repo }
    func getFiltered(search: String, priority: TaskItem.Priority?) async -> [TaskItem] {
        let all = await repo.fetchAll()
        return all.filter {
            (search.isEmpty || $0.title.localizedCaseInsensitiveContains(search)) &&
            (priority == nil || $0.priority == priority)
        }
    }
}

// 4. Composite
protocol ValidationRule { func validate(_ value: String) -> Bool; var errorMessage: String { get } }
struct NotEmptyRule: ValidationRule { let errorMessage = "Must not be empty"; func validate(_ v: String) -> Bool { !v.trimmingCharacters(in: .whitespaces).isEmpty } }
struct MinLengthRule: ValidationRule { let min: Int; var errorMessage: String { "Min \(min) chars" }; func validate(_ v: String) -> Bool { v.count >= min } }
struct MaxLengthRule: ValidationRule { let max: Int; var errorMessage: String { "Max \(max) chars" }; func validate(_ v: String) -> Bool { v.count <= max } }

struct CompositeValidation: ValidationRule {
    let rules: [ValidationRule]
    var errorMessage: String { rules.first { !$0.validate("") }?.errorMessage ?? "" }
    func validate(_ v: String) -> Bool { rules.allSatisfy { $0.validate(v) } }
}
