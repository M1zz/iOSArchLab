import Foundation
import Combine

// MARK: - Redux Store (Start)

// TODO: State 정의
struct AppState: Equatable {
    // var tasks: [TaskItem] = []
    // var searchText = ""
    // var filterPriority: TaskItem.Priority? = nil
}

// TODO: Action 정의
enum AppAction {
    // case loadTasks
    // case addTask(title: String, priority: TaskItem.Priority)
    // case toggleTask(id: UUID)
    // case deleteTask(id: UUID)
}

// TODO: Effect 정의
// struct Effect { let run: () async -> AppAction? }

// TODO: Reducer (순수 함수)
// func appReducer(state: inout AppState, action: AppAction) -> [Effect] { ... }

// TODO: Store
// @MainActor final class Store: ObservableObject {
//     @Published private(set) var state: AppState
//     func send(_ action: AppAction) { ... }
// }
