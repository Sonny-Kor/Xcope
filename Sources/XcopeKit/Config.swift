import Foundation

/// `.xcope.json` at the repository root. Every key is optional.
public struct Config: Sendable {
    /// If a file matching one of these patterns changes, nothing is edited (= full run).
    public var fullRunPatterns: [String] = []
    /// Changes to files matching these patterns are ignored.
    public var ignorePatterns: [String] = []
    /// Test target to keep when no test is affected.
    /// Needed because xcodebuild fails the test step when nothing is left to test.
    public var sentinel: String?
    /// When a file that belongs to no target changes: "ignore" (default) or "full"
    public var unownedFiles: String = "ignore"
    /// Ownership Xcope cannot detect. "pattern": ["target", ...] — a change to a matching file affects those targets.
    public var extraOwners: [String: [String]] = [:]

    public init() {}

    /// Files that always trigger a full run, because the dependency graph cannot tell what they affect.
    static let builtInFullRunPatterns = [
        "**/Package.resolved",
        "**/*.pbxproj",
        "**/*.xcconfig",
        "**/*.xcscheme",
        "**/*.xcworkspacedata",
        "**/*.xctestplan",
        "**/ci_scripts/**",
        ".xcope.json",
        // Tuist: shared helpers, external dependencies, workspace definition
        "Tuist/**",
        "Workspace.swift",
        "Tuist.swift",
    ]

    public static func load(root: URL) throws -> Config {
        let url = root.appendingPathComponent(".xcope.json")
        guard FileManager.default.fileExists(atPath: url.path) else { return Config() }
        let object = try JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any] ?? [:]
        var config = Config()
        config.fullRunPatterns = object["fullRunPatterns"] as? [String] ?? []
        config.ignorePatterns = object["ignorePatterns"] as? [String] ?? []
        config.sentinel = object["sentinel"] as? String
        config.unownedFiles = object["unownedFiles"] as? String ?? "ignore"
        config.extraOwners = object["extraOwners"] as? [String: [String]] ?? [:]
        return config
    }
}

/// A small glob supporting only `**` (anything, including `/`), `*` (anything except `/`) and `?`.
enum Glob {
    static func matches(_ pattern: String, _ path: String) -> Bool {
        var regex = "^"
        var chars = Array(pattern)
        var i = 0
        // A leading "**/" is optional so files at the root match too.
        if pattern.hasPrefix("**/") {
            regex += "(?:.*/)?"
            chars = Array(pattern.dropFirst(3))
        }
        while i < chars.count {
            let c = chars[i]
            if c == "*" {
                if i + 1 < chars.count, chars[i + 1] == "*" {
                    if i + 2 < chars.count, chars[i + 2] == "/" {
                        regex += "(?:.*/)?"
                        i += 3
                    } else {
                        regex += ".*"
                        i += 2
                    }
                    continue
                }
                regex += "[^/]*"
            } else if c == "?" {
                regex += "[^/]"
            } else {
                regex += NSRegularExpression.escapedPattern(for: String(c))
            }
            i += 1
        }
        regex += "$"
        return path.range(of: regex, options: .regularExpression) != nil
    }
}
