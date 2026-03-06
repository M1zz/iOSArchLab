import Foundation

protocol TaskListViewProtocol: AnyObject {
    func showTasks(_ tasks: [TaskItem])
    func showError(_ message: String)
    func showAddTaskDialog()
}
