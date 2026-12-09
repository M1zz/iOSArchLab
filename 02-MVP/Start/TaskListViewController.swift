import UIKit

// MARK: - MVP View (Start)
// TODO: TaskListViewProtocol을 구현하세요

class TaskListViewController: UITableViewController {

    // TODO: presenter를 생성하세요
    // private let presenter = TaskListPresenter(sortStrategy: DateSortStrategy())

    private var tasks: [TaskItem] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Tasks (MVP)"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add, target: self, action: #selector(addTapped))
        // TODO: presenter.view = self
        // TODO: presenter.viewDidLoad()
    }

    @objc private func addTapped() {
        // TODO: presenter.didTapAdd()
    }

    // MARK: - TableView DataSource

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tasks.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        // TODO: task 정보 표시
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        // TODO: presenter.didToggleTask(at: indexPath.row)
    }

    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        // TODO: presenter.didDeleteTask(at: indexPath.row)
    }
}

// TODO: TaskListViewProtocol 구현
// extension TaskListViewController: TaskListViewProtocol { ... }
