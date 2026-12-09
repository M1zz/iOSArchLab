import SwiftUI

@main
struct MVPStartApp: App {
    var body: some Scene {
        WindowGroup {
            MVPStartWrapper()
        }
    }
}

struct MVPStartWrapper: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        UINavigationController(rootViewController: TaskListViewController())
    }
    func updateUIViewController(_ vc: UINavigationController, context: Context) {}
}
