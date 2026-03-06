import Foundation

struct TaskItem: Identifiable, Codable, Equatable, Hashable {
    let id: UUID
    var title: String
    var isCompleted: Bool
    var priority: Priority
    var createdAt: Date
    
    enum Priority: Int, Codable, CaseIterable, Comparable, Hashable {
        case low = 0, medium = 1, high = 2
        
        var label: String {
            switch self {
            case .low: "Low"
            case .medium: "Medium"
            case .high: "High"
            }
        }
        
        var emoji: String {
            switch self {
            case .low: "🟢"
            case .medium: "🟡"
            case .high: "🔴"
            }
        }
        
        static func < (lhs: Self, rhs: Self) -> Bool {
            lhs.rawValue < rhs.rawValue
        }
    }
    
    init(id: UUID = UUID(), title: String, isCompleted: Bool = false,
         priority: Priority = .medium, createdAt: Date = Date()) {
        self.id = id; self.title = title; self.isCompleted = isCompleted
        self.priority = priority; self.createdAt = createdAt
    }
}

extension TaskItem {
    static let samples: [TaskItem] = [
        TaskItem(title: "Buy groceries", priority: .high),
        TaskItem(title: "Read Swift docs", priority: .medium),
        TaskItem(title: "Clean desk", isCompleted: true, priority: .low),
        TaskItem(title: "Write blog post", priority: .medium),
        TaskItem(title: "Exercise", priority: .high),
    ]
}
