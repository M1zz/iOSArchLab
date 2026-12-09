import SwiftUI

// MARK: - Clean Architecture View (Start)

struct CleanTaskListView: View {
    @StateObject private var viewModel = CleanViewModel()

    var body: some View {
        NavigationStack {
            List(viewModel.filteredTasks) { task in
                HStack {
                    Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(task.isCompleted ? .green : .gray)
                    Text("\(task.priority.emoji) \(task.title)")
                }
            }
            .navigationTitle("Tasks (Clean)")
        }
        .onAppear { viewModel.loadTasks() }
    }
}
