import SwiftUI

@main
struct MVPFinishApp: App {
    var body: some Scene {
        WindowGroup {
            MVPFinishWrapper()
        }
    }
}

struct MVPFinishWrapper: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        UINavigationController(rootViewController: TaskListViewController())
    }
    func updateUIViewController(_ vc: UINavigationController, context: Context) {}
}
