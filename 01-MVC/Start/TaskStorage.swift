import Foundation

// MARK: - Singleton 패턴
// TODO: shared 인스턴스와 CRUD 메서드를 완성하세요

final class TaskStorage {
    // TODO: Singleton 인스턴스를 만드세요
    // static let shared = TaskStorage()
    // private init() {}
    
    private let key = "mvc_tasks"
    
    func loadAll() -> [TaskItem] {
        // TODO: UserDefaults에서 [TaskItem]을 디코딩하여 반환
        return []
    }
    
    func saveAll(_ tasks: [TaskItem]) {
        // TODO: [TaskItem]을 UserDefaults에 인코딩하여 저장
    }
    
    func add(_ task: TaskItem) {
        // TODO: 기존 목록에 추가
    }
    
    func update(_ task: TaskItem) {
        // TODO: id가 같은 항목을 찾아서 교체
    }
    
    func delete(id: UUID) {
        // TODO: id가 같은 항목을 제거
    }
}
