import Network

public struct SettingViewModel: Sendable {
    public init() {}
    public var host: String { APIClient().baseURL() }
}
