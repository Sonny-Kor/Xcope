import Data

public enum UserName {
    public static var current: String { UserStore.load().capitalized }
}
