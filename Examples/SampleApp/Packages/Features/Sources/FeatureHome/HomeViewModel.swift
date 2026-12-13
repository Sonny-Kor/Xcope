import Core

public struct HomeViewModel: Sendable {
    public init() {}
    public var title: String { "Home: " + UserService().endpoint() }
}
