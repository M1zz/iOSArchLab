import Foundation
import Combine

// MARK: - MVVM ViewModel (Start)

protocol TaskCommand {
    func execute()
    func undo()
}

// TODO: ToggleTaskCommand, DeleteTaskCommand 구현

@MainActor
final class TaskListViewModel: ObservableObject {
    // TODO: @Published 프로퍼티들 선언
    // @Published var tasks: [TaskItem] = []
    // @Published var searchText = ""
    // @Published var filterPriority: TaskItem.Priority? = nil
    // @Published var filteredTasks: [TaskItem] = []
    
    // TODO: Combine으로 검색+필터 파이프라인
    // $tasks.combineLatest($searchText, $filterPriority).map { ... }
    
    func addTask(title: String) {
        // TODO: Factory Method로 TaskItem 생성
    }
    
    func toggleTask(_ task: TaskItem) {
        // TODO: Command 패턴으로 토글
    }
    
    func undo() {
        // TODO: 마지막 Command를 undo()
    }
}
