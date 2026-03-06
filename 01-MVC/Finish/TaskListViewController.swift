import UIKit

// MARK: - MVC Finish (완성본)
// 주목: Controller가 Model 접근 + View 설정 + 사용자 인터랙션을 모두 처리

class TaskListViewController: UITableViewController {
    
    private var tasks: [TaskItem] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Tasks (MVC)"
        setupUI()
        loadTasks()
    }
    
    private func setupUI() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add, target: self, action: #selector(addTapped))
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }
    
    private func loadTasks() {
        tasks = TaskStorage.shared.loadAll()
        tableView.reloadData()
    }
    
    @objc private func addTapped() {
        let alert = UIAlertController(title: "New Task", message: nil, preferredStyle: .alert)
        alert.addTextField { $0.placeholder = "Task title" }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Add", style: .default) { [weak self] _ in
            guard let title = alert.textFields?.first?.text, !title.isEmpty else { return }
            TaskStorage.shared.add(TaskItem(title: title))
            self?.loadTasks()
        })
        present(alert, animated: true)
    }
    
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
        tasks[ip.row].isCompleted.toggle()
        TaskStorage.shared.update(tasks[ip.row])
        tv.reloadRows(at: [ip], with: .automatic)
    }
    
    override func tableView(_ tv: UITableView, commit style: UITableViewCell.EditingStyle, forRowAt ip: IndexPath) {
        guard style == .delete else { return }
        let id = tasks[ip.row].id
        tasks.remove(at: ip.row)
        TaskStorage.shared.delete(id: id)
        tv.deleteRows(at: [ip], with: .fade)
    }
}
