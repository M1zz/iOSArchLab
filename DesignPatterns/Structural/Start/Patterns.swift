import Foundation

// 1. Adapter — TODO: ExternalTaskDTO → TaskItem 변환
struct ExternalTaskDTO: Decodable {
    let task_id: String; let task_name: String; let is_done: Int; let prio: String
}

// 2. Decorator — TODO: LoggingTaskRepository (기존 repo에 로깅 덧씌우기)

// 3. Facade — TODO: TaskServiceFacade (복잡한 내부 → 단순 메서드)

// 4. Composite — TODO: CompositeValidation (여러 규칙을 하나처럼)
protocol ValidationRule {
    func validate(_ value: String) -> Bool
    var errorMessage: String { get }
}
