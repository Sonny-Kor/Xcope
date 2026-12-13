import Core

public enum UserStore {
    public static func load() -> String { Storage.value(for: "name") ?? "guest" }
}
