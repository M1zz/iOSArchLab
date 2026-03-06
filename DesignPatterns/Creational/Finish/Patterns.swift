import Foundation

// 1. Singleton
final class AppConfig {
    static let shared = AppConfig()
    private init() {}
    var apiBaseURL = "https://api.example.com"
    var maxRetryCount = 3
}

// 2. Factory Method
protocol AppNotification { var title: String { get }; func send() }
enum NotificationType { case push, email, sms }
struct PushNotification: AppNotification { let title: String; func send() { print("Push: \(title)") } }
struct EmailNotification: AppNotification { let title: String; func send() { print("Email: \(title)") } }
struct SMSNotification: AppNotification { let title: String; func send() { print("SMS: \(title)") } }

struct NotificationFactory {
    static func create(type: NotificationType, title: String) -> AppNotification {
        switch type {
        case .push: PushNotification(title: title)
        case .email: EmailNotification(title: title)
        case .sms: SMSNotification(title: title)
        }
    }
}

// 3. Abstract Factory
protocol ThemeFactory {
    func makeBackground() -> String; func makeText() -> String; func makeAccent() -> String
}
struct LightTheme: ThemeFactory {
    func makeBackground() -> String { "#FFF" }; func makeText() -> String { "#000" }; func makeAccent() -> String { "#007AFF" }
}
struct DarkTheme: ThemeFactory {
    func makeBackground() -> String { "#1C1C1E" }; func makeText() -> String { "#FFF" }; func makeAccent() -> String { "#0A84FF" }
}

// 4. Builder
final class RequestBuilder {
    private var url: String?; private var method = "GET"
    private var headers: [String:String] = [:]; private var body: Data?
    func setURL(_ u: String) -> Self { url = u; return self }
    func setMethod(_ m: String) -> Self { method = m; return self }
    func addHeader(_ k: String, _ v: String) -> Self { headers[k] = v; return self }
    func setBody(_ d: Data?) -> Self { body = d; return self }
    func build() -> URLRequest? {
        guard let url, let u = URL(string: url) else { return nil }
        var r = URLRequest(url: u); r.httpMethod = method; r.httpBody = body
        headers.forEach { r.setValue($1, forHTTPHeaderField: $0) }; return r
    }
}
