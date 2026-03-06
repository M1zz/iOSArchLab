import SwiftUI

// MARK: - MVVM View (완성)

struct TaskListView: View {
    @StateObject private var viewModel = TaskListViewModel()
    @State private var newTitle = ""
    @State private var newPriority: TaskItem.Priority = .medium
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.filteredTasks) { task in
                    TaskRow(task: task, onToggle: { viewModel.toggleTask(task) })
                }
                .onDelete { offsets in
                    offsets.forEach { viewModel.deleteTask(viewModel.filteredTasks[$0]) }
                }
            }
            .listStyle(.plain)
            .searchable(text: $viewModel.searchText, prompt: "Search tasks")
            .navigationTitle("Tasks (MVVM)")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button { viewModel.undo() } label: {
                        Image(systemName: "arrow.uturn.backward")
                    }.disabled(!viewModel.canUndo)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Button("All") { viewModel.filterPriority = nil }
                        ForEach(TaskItem.Priority.allCases, id: \.self) { p in
                            Button("\(p.emoji) \(p.label)") { viewModel.filterPriority = p }
                        }
                    } label: { Image(systemName: "line.3.horizontal.decrease.circle") }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button { viewModel.showAddSheet = true } label: { Image(systemName: "plus") }
                }
            }
            .sheet(isPresented: $viewModel.showAddSheet) {
                AddTaskSheet(title: $newTitle, priority: $newPriority) {
                    viewModel.addTask(title: newTitle, priority: newPriority)
                    newTitle = ""; newPriority = .medium; viewModel.showAddSheet = false
                }
            }
        }
    }
}

struct TaskRow: View {
    let task: TaskItem; let onToggle: () -> Void
    var body: some View {
        HStack {
            Button(action: onToggle) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(task.isCompleted ? .green : .gray)
            }.buttonStyle(.plain)
            Text("\(task.priority.emoji) \(task.title)")
                .strikethrough(task.isCompleted)
                .foregroundStyle(task.isCompleted ? .secondary : .primary)
        }
    }
}

struct AddTaskSheet: View {
    @Binding var title: String; @Binding var priority: TaskItem.Priority; let onAdd: () -> Void
    var body: some View {
        NavigationStack {
            Form {
                TextField("Task title", text: $title)
                Picker("Priority", selection: $priority) {
                    ForEach(TaskItem.Priority.allCases, id: \.self) { Text("\($0.emoji) \($0.label)").tag($0) }
                }.pickerStyle(.segmented)
            }
            .navigationTitle("New Task")
            .toolbar { ToolbarItem(placement: .confirmationAction) { Button("Add", action: onAdd).disabled(title.isEmpty) } }
        }.presentationDetents([.medium])
    }
}
