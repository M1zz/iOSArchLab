import UIKit

// MARK: - MVC Start
// TODO: MVC 패턴으로 Task 목록 화면을 완성하세요.
//
// 주목: Controller가 얼마나 커지는지 느껴보세요!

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
        // TODO: TaskStorage.shared에서 tasks를 로드하고 tableView를 리로드하세요
    }
    
    @objc private func addTapped() {
        // TODO: UIAlertController로 새 Task 추가 UI를 만드세요
    }
    
    // MARK: - TableView DataSource
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // TODO: tasks.count 반환
        return 0
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        // TODO: task의 title, priority emoji, 완료 상태를 표시하세요
        return cell
    }
    
    // MARK: - TableView Delegate
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        // TODO: 완료 상태를 토글하세요
    }
    
    override func tableView(_ tableView: UITableView,
                            commit editingStyle: UITableViewCell.EditingStyle,
                            forRowAt indexPath: IndexPath) {
        // TODO: 스와이프 삭제를 구현하세요
    }
}
