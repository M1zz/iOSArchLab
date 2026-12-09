import UIKit

// MARK: - MVP View (Finish)

class TaskListViewController: UITableViewController, TaskListViewProtocol {

    private let presenter = TaskListPresenter(sortStrategy: DateSortStrategy())
    private var tasks: [TaskItem] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Tasks (MVP)"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add, target: self, action: #selector(addTapped))
        presenter.view = self
        presenter.viewDidLoad()
    }

    @objc private func addTapped() { presenter.didTapAdd() }

    // MARK: - TableView

    override func tableView(_ tv: UITableView, numberOfRowsInSection s: Int) -> Int { tasks.count }

    override func tableView(_ tv: UITableView, cellForRowAt ip: IndexPath) -> UITableViewCell {
        let cell = tv.dequeueReusableCell(withIdentifier: "cell", for: ip)
        let task = tasks[ip.row]
        cell.textLabel?.text = "\(task.priority.emoji) \(task.title)"
        cell.textLabel?.textColor = task.isCompleted ? .secondaryLabel : .label
        cell.accessoryType = task.isCompleted ? .checkmark : .none
        return cell
    }

    override func tableView(_ tv: UITableView, didSelectRowAt ip: IndexPath) {
        tv.deselectRow(at: ip, animated: true)
        presenter.didToggleTask(at: ip.row)
    }

    override func tableView(_ tv: UITableView, commit style: UITableViewCell.EditingStyle, forRowAt ip: IndexPath) {
        guard style == .delete else { return }
        presenter.didDeleteTask(at: ip.row)
    }

    // MARK: - TaskListViewProtocol

    func showTasks(_ tasks: [TaskItem]) {
        self.tasks = tasks
        tableView.reloadData()
    }

    func showError(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func showAddTaskDialog() {
        let alert = UIAlertController(title: "New Task", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.placeholder = "Task title" }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Add", style: .default) { [weak self] _ in
            guard let title = alert.textFields?.first?.text else { return }
            self?.presenter.didAddTask(title: title)
        })
        present(alert, animated: true)
    }
}
