import SwiftUI

// MARK: - Views (Start)
// TODO: Coordinator를 통한 화면 전환을 구현하세요

struct CoordinatorView: View {
    @StateObject private var coordinator = AppCoordinator()
    @StateObject private var viewModel = TaskListViewModel()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            CoordTaskListView(viewModel: viewModel, coordinator: coordinator)
            // TODO: .navigationDestination(for:) 추가
        }
        .environmentObject(coordinator)
    }
}

struct CoordTaskListView: View {
    @ObservedObject var viewModel: TaskListViewModel
    @ObservedObject var coordinator: AppCoordinator

    var body: some View {
        List(viewModel.filteredTasks) { task in
            // TODO: coordinator.push()로 화면 전환
            Text("\(task.priority.emoji) \(task.title)")
        }
        .navigationTitle("Tasks (MVVM+C)")
    }
}

struct TaskDetailView: View {
    let task: TaskItem
    var body: some View {
        VStack(spacing: 16) {
            Text(task.title).font(.title)
            Text(task.priority.emoji + " " + task.priority.label)
        }.navigationTitle("Detail")
    }
}
