import Foundation

// ============================================================
// 1. Singleton — TODO: AppConfig 구현
// ============================================================

// 2. Factory Method — TODO: NotificationFactory 구현
protocol AppNotification {
    var title: String { get }
    func send()
}

// 3. Abstract Factory — TODO: ThemeFactory (Light/Dark)

// 4. Builder — TODO: RequestBuilder (chaining)
