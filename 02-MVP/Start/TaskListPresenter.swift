import Foundation

// MARK: - MVP Presenter (Start)

// Strategy 패턴: 정렬 전략
protocol TaskSortStrategy {
    func sort(_ tasks: [TaskItem]) -> [TaskItem]
}

// TODO: 구체적인 정렬 전략을 구현하세요
// struct DateSortStrategy: TaskSortStrategy { ... }
// struct PrioritySortStrategy: TaskSortStrategy { ... }

final class TaskListPresenter {
    weak var view: TaskListViewProtocol?
    private var tasks: [TaskItem] = []
    private var sortStrategy: TaskSortStrategy
    
    init(sortStrategy: TaskSortStrategy) {
        self.sortStrategy = sortStrategy
    }
    
    func viewDidLoad() {
        // TODO: tasks를 로드하고 정렬 후 view에 전달
    }
    
    func didTapAdd() {
        // TODO: view?.showAddTaskDialog()
    }
    
    func didAddTask(title: String) {
        // TODO: 새 TaskItem 생성, 저장, 정렬, view 갱신
    }
    
    func didToggleTask(at index: Int) {
        // TODO: 완료 상태 토글 후 view 업데이트
    }
    
    func didDeleteTask(at index: Int) {
        // TODO: 삭제 후 view 업데이트
    }
    
    func didChangeSortStrategy(_ strategy: TaskSortStrategy) {
        // TODO: 전략 교체 후 재정렬
    }
}
