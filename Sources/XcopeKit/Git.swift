import Foundation

enum Git {
    static func repositoryRoot(from directory: URL) throws -> URL {
        let path = try Shell.run(["git", "rev-parse", "--show-toplevel"], in: directory)
            .trimmingCharacters(in: .whitespacesAndNewlines)
        return URL(fileURLWithPath: path)
    }

    static func hasCommit(_ ref: String, in root: URL) -> Bool {
        (try? Shell.run(["git", "cat-file", "-e", "\(ref)^{commit}"], in: root)) != nil
    }

    /// Files changed from the merge base of base and head up to head (relative to the repository root).
    /// Uses `base...head` so only what the PR branch changed is included.
    static func changedFiles(base: String, head: String, in root: URL) throws -> [String] {
        let output: String
        do {
            output = try Shell.run(["git", "diff", "--name-only", "--no-renames", "\(base)...\(head)"], in: root)
        } catch {
            // In a shallow clone without a merge base, compare the two commits directly.
            output = try Shell.run(["git", "diff", "--name-only", "--no-renames", base, head], in: root)
        }
        return output.split(separator: "\n").map(String.init).filter { !$0.isEmpty }
    }
}
