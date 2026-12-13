import Network

public struct UserService: Sendable {
    let client = APIClient()
    public init() {}
    public func endpoint() -> String { client.baseURL() + "/users" }
}
