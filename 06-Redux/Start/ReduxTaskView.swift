import SwiftUI

// MARK: - Redux View (Start)
// TODO: Store를 구독하고 Action을 send하는 View를 만드세요

struct ReduxTaskView: View {
    // TODO: @StateObject private var store = Store()

    var body: some View {
        NavigationStack {
            // TODO: List, toolbar, .searchable 구현
            // store.send(.loadTasks) 등으로 Action 전송
            Text("TODO: Implement Redux View")
                .navigationTitle("Tasks (Redux)")
        }
    }
}
