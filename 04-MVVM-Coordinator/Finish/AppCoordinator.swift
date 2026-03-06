import SwiftUI

// MARK: - Coordinator (완성)

enum AppRoute: Hashable, Identifiable {
    case taskDetail(TaskItem)
    case addTask
    
    var id: String {
        switch self {
        case .taskDetail(let t): "detail-\(t.id)"
        case .addTask: "add"
        }
    }
}

@MainActor
final class AppCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    @Published var sheet: AppRoute? = nil
    
    func push(_ route: AppRoute) { path.append(route) }
    func pop() { guard !path.isEmpty else { return }; path.removeLast() }
    func present(_ route: AppRoute) { sheet = route }
    func dismissSheet() { sheet = nil }
    
    // Builder: 각 화면 조립
    @ViewBuilder
    func buildView(for route: AppRoute) -> some View {
        switch route {
        case .taskDetail(let task): TaskDetailView(task: task)
        case .addTask: Text("Add Task Sheet")
        }
    }
}

struct CoordinatorView: View {
    @StateObject private var coordinator = AppCoordinator()
    @StateObject private var viewModel = TaskListViewModel()
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            CoordTaskListView(viewModel: viewModel, coordinator: coordinator)
                .navigationDestination(for: AppRoute.self) { coordinator.buildView(for: $0) }
        }
        .sheet(item: $coordinator.sheet) { coordinator.buildView(for: $0) }
        .environmentObject(coordinator)
    }
}

struct CoordTaskListView: View {
    @ObservedObject var viewModel: TaskListViewModel
    @ObservedObject var coordinator: AppCoordinator
    
    var body: some View {
        List(viewModel.filteredTasks) { task in
            Button { coordinator.push(.taskDetail(task)) } label: {
                Text("\(task.priority.emoji) \(task.title)")
            }
        }
        .navigationTitle("Tasks (MVVM+C)")
        .toolbar { Button { coordinator.present(.addTask) } label: { Image(systemName: "plus") } }
    }
}

struct TaskDetailView: View {
    let task: TaskItem
    @EnvironmentObject var coordinator: AppCoordinator
    
    var body: some View {
        VStack(spacing: 16) {
            Text(task.title).font(.title)
            Text(task.priority.emoji + " " + task.priority.label)
            Text(task.isCompleted ? "Completed" : "Pending")
                .foregroundStyle(task.isCompleted ? .green : .orange)
            Button("Go Back") { coordinator.pop() }
        }.navigationTitle("Detail")
    }
}
