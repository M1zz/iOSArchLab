import SwiftUI

// MARK: - Clean Architecture View (Finish)

struct CleanTaskListView: View {
    @StateObject private var viewModel = CleanViewModel()
    @State private var showAdd = false
    @State private var newTitle = ""
    @State private var newPriority: TaskItem.Priority = .medium

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.filteredTasks) { task in
                    HStack {
                        Button { viewModel.toggleTask(task) } label: {
                            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(task.isCompleted ? .green : .gray)
                        }.buttonStyle(.plain)
                        Text("\(task.priority.emoji) \(task.title)")
                            .strikethrough(task.isCompleted)
                    }
                }
                .onDelete { offsets in
                    offsets.forEach { viewModel.deleteTask(viewModel.filteredTasks[$0]) }
                }
            }
            .searchable(text: $viewModel.searchText)
            .navigationTitle("Tasks (Clean)")
            .toolbar {
                Button { showAdd = true } label: { Image(systemName: "plus") }
            }
            .sheet(isPresented: $showAdd) {
                NavigationStack {
                    Form {
                        TextField("Title", text: $newTitle)
                        Picker("Priority", selection: $newPriority) {
                            ForEach(TaskItem.Priority.allCases, id: \.self) {
                                Text("\($0.emoji) \($0.label)").tag($0)
                            }
                        }.pickerStyle(.segmented)
                    }
                    .navigationTitle("New Task")
                    .toolbar {
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Add") {
                                viewModel.addTask(title: newTitle, priority: newPriority)
                                newTitle = ""; showAdd = false
                            }.disabled(newTitle.isEmpty)
                        }
                    }
                }.presentationDetents([.medium])
            }
        }
        .onAppear { viewModel.loadTasks() }
        .alert("Error", isPresented: Binding(
            get: { viewModel.error != nil },
            set: { if !$0 { viewModel.error = nil } }
        )) {} message: { Text(viewModel.error ?? "") }
    }
}
