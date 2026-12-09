import SwiftUI

@main
struct MVCFinishApp: App {
    var body: some Scene {
        WindowGroup {
            MVCFinishWrapper()
        }
    }
}

struct MVCFinishWrapper: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        UINavigationController(rootViewController: TaskListViewController())
    }
    func updateUIViewController(_ vc: UINavigationController, context: Context) {}
}
