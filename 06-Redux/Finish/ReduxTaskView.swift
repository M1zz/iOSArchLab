import SwiftUI

struct ReduxTaskView: View {
    @StateObject private var store = Store()
    @State private var showAdd = false
    @State private var newTitle = ""
    @State private var newPriority: TaskItem.Priority = .medium
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(store.state.filteredTasks) { task in
                    HStack {
                        Button { store.send(.toggleTask(id: task.id)) } label: {
                            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(task.isCompleted ? .green : .gray)
                        }.buttonStyle(.plain)
                        Text("\(task.priority.emoji) \(task.title)").strikethrough(task.isCompleted)
                    }
                }
                .onDelete { $0.forEach { store.send(.deleteTask(id: store.state.filteredTasks[$0].id)) } }
            }
            .searchable(text: Binding(
                get: { store.state.searchText },
                set: { store.send(.setSearchText($0)) }
            ))
            .navigationTitle("Tasks (Redux)")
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
                        }
                    }.toolbar {
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Add") {
                                store.send(.addTask(title: newTitle, priority: newPriority))
                                newTitle = ""; showAdd = false
                            }
                        }
                    }
                }.presentationDetents([.medium])
            }
        }
        .onAppear { store.send(.loadTasks) }
    }
}
