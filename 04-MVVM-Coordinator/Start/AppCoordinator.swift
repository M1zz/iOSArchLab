import SwiftUI

// MARK: - Coordinator (Start)

enum AppRoute: Hashable {
    case taskDetail(TaskItem)
    case addTask
}

@MainActor
final class AppCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    @Published var sheet: AppRoute? = nil
    
    func push(_ route: AppRoute) {
        // TODO: path.append(route)
    }
    
    func pop() {
        // TODO: path.removeLast()
    }
    
    func present(_ route: AppRoute) {
        // TODO: sheet = route
    }
    
    func dismissSheet() {
        // TODO: sheet = nil
    }
    
    // TODO: Builder - Route에 따른 View 생성
    // @ViewBuilder func buildView(for route: AppRoute) -> some View { ... }
}
