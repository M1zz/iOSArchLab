import Foundation

protocol TaskRepositoryProtocol {
    func fetchAll() async -> [TaskItem]
    func save(_ task: TaskItem) async
    func delete(id: UUID) async
    func update(_ task: TaskItem) async
}
