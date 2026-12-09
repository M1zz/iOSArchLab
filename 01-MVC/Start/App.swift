import SwiftUI

@main
struct MVCStartApp: App {
    var body: some Scene {
        WindowGroup {
            MVCStartWrapper()
        }
    }
}

struct MVCStartWrapper: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        UINavigationController(rootViewController: TaskListViewController())
    }
    func updateUIViewController(_ vc: UINavigationController, context: Context) {}
}
