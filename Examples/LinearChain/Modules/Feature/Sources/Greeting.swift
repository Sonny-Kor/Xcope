import Domain

public enum Greeting {
    public static var text: String { "Hello, \(UserName.current)" }
}
