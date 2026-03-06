import Foundation
import Combine

// 1. Observer
final class TaskEventBus {
    static let shared = TaskEventBus()
    enum Event { case added(TaskItem), updated(TaskItem), deleted(UUID) }
    private let subject = PassthroughSubject<Event, Never>()
    var publisher: AnyPublisher<Event, Never> { subject.eraseToAnyPublisher() }
    func emit(_ event: Event) { subject.send(event) }
}

// 2. Strategy
protocol AuthStrategy { func authenticate(_ creds: [String:String]) async throws -> String }
struct PasswordAuth: AuthStrategy {
    func authenticate(_ c: [String:String]) async throws -> String { "token_pw_\(c["email"] ?? "")" }
}
struct BiometricAuth: AuthStrategy {
    func authenticate(_ c: [String:String]) async throws -> String { "token_bio" }
}
struct OAuthStrategy: AuthStrategy {
    let provider: String
    func authenticate(_ c: [String:String]) async throws -> String { "token_\(provider)" }
}

final class AuthManager {
    var strategy: AuthStrategy
    init(strategy: AuthStrategy = PasswordAuth()) { self.strategy = strategy }
    func login(_ creds: [String:String]) async throws -> String { try await strategy.authenticate(creds) }
}

// 3. Command
protocol Undoable { func execute(); func undo() }
final class CommandManager {
    private var undoStack: [Undoable] = []; private var redoStack: [Undoable] = []
    func execute(_ cmd: Undoable) { cmd.execute(); undoStack.append(cmd); redoStack.removeAll() }
    func undo() { guard let c = undoStack.popLast() else { return }; c.undo(); redoStack.append(c) }
    func redo() { guard let c = redoStack.popLast() else { return }; c.execute(); undoStack.append(c) }
    var canUndo: Bool { !undoStack.isEmpty }; var canRedo: Bool { !redoStack.isEmpty }
}

// 4. State
protocol NetworkState { func fetch(url: URL) async throws -> Data; var label: String { get } }
struct OnlineState: NetworkState {
    let label = "Online"
    func fetch(url: URL) async throws -> Data { let (d,_) = try await URLSession.shared.data(from: url); return d }
}
struct OfflineState: NetworkState {
    let label = "Offline"
    func fetch(url: URL) async throws -> Data { throw URLError(.notConnectedToInternet) }
}

final class NetworkManager {
    var state: NetworkState = OnlineState()
    func fetchData(from url: URL) async throws -> Data { try await state.fetch(url: url) }
    func goOffline() { state = OfflineState() }
    func goOnline() { state = OnlineState() }
}
