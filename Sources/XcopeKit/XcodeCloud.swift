import Foundation

/// Environment variables Xcode Cloud passes to `ci_scripts`.
public struct XcodeCloudEnvironment: Sendable {
    public let repositoryPath: String?
    public let pullRequestTargetCommit: String?
    public let pullRequestTargetBranch: String?
    public let pullRequestSourceCommit: String?
    public let commit: String?

    public init(_ env: [String: String] = ProcessInfo.processInfo.environment) {
        func value(_ key: String) -> String? {
            guard let v = env[key], !v.isEmpty else { return nil }
            return v
        }
        repositoryPath = value("CI_PRIMARY_REPOSITORY_PATH")
        pullRequestTargetCommit = value("CI_PULL_REQUEST_TARGET_COMMIT")
        pullRequestTargetBranch = value("CI_PULL_REQUEST_TARGET_BRANCH")
        pullRequestSourceCommit = value("CI_PULL_REQUEST_SOURCE_COMMIT")
        commit = value("CI_COMMIT")
    }

    public var isPullRequest: Bool { pullRequestTargetCommit != nil }

    /// Fetches the target branch if the base commit is missing from the clone. Returns false if it is still missing.
    public func ensureBaseCommit(in root: URL) -> Bool {
        guard let base = pullRequestTargetCommit else { return false }
        if Git.hasCommit(base, in: root) { return true }
        if let branch = pullRequestTargetBranch {
            _ = try? Shell.run(["git", "fetch", "--no-tags", "origin", branch], in: root)
        }
        if Git.hasCommit(base, in: root) { return true }
        _ = try? Shell.run(["git", "fetch", "--no-tags", "origin", base], in: root)
        return Git.hasCommit(base, in: root)
    }
}

public enum Report {
    public static func text(_ result: AnalysisResult) -> String {
        var lines: [String] = []
        lines.append("Changed files: \(result.changedFiles.count)")

        if let reason = result.fullRunReason {
            lines.append("→ Full run: \(reason)")
            lines.append("  Test plans and schemes were left unchanged.")
            return lines.joined(separator: "\n")
        }

        for (file, nodes) in result.owners.sorted(by: { $0.key < $1.key }) {
            lines.append("  \(file) → \(nodes.map(\.target).joined(separator: ", "))")
        }
        for file in result.unownedFiles { lines.append("  \(file) → (no owning target, ignored)") }
        for file in result.ignoredFiles { lines.append("  \(file) → (ignorePatterns, ignored)") }

        lines.append("")
        lines.append("Affected targets: \(result.affected.count)")
        for node in result.affected.keys.sorted() {
            let chain = result.chain(to: node).map(\.target).joined(separator: " → ")
            lines.append("  \(node.target)  (\(chain))")
        }

        for scheme in result.schemes {
            lines.append("")
            lines.append("Scheme \(scheme.path)")
            lines.append("  Run tests: \(scheme.keptTests.isEmpty ? "-" : scheme.keptTests.joined(separator: ", "))\(scheme.usedSentinel ? "  (no affected tests, kept the sentinel)" : "")")
            lines.append("  Removed tests: \(scheme.removedTests.isEmpty ? "-" : scheme.removedTests.joined(separator: ", "))")
            lines.append("  Kept build entries: \(scheme.keptBuilds.isEmpty ? "-" : scheme.keptBuilds.joined(separator: ", "))")
            lines.append("  Disabled build entries (still built if a kept target needs them): \(scheme.skippedBuilds.count)")
        }

        for plan in result.testPlans {
            lines.append("")
            lines.append("Test plan \(plan.path)")
            lines.append("  Run: \(plan.kept.isEmpty ? "-" : plan.kept.joined(separator: ", "))\(plan.usedSentinel ? "  (no affected tests, kept the sentinel)" : "")")
            lines.append("  Removed: \(plan.removed.isEmpty ? "-" : plan.removed.joined(separator: ", "))")
        }
        return lines.joined(separator: "\n")
    }

    public static func json(_ result: AnalysisResult) throws -> String {
        let object: [String: Any] = [
            "changedFiles": result.changedFiles,
            "fullRun": result.fullRunReason != nil,
            "fullRunReason": result.fullRunReason as Any? ?? NSNull(),
            "affected": result.affected.keys.sorted().map { node in
                [
                    "container": node.container,
                    "target": node.target,
                    "kind": node.kind.rawValue,
                    "because": result.chain(to: node).map(\.target),
                ] as [String: Any]
            },
            "unownedFiles": result.unownedFiles,
            "schemes": result.schemes.map {
                [
                    "path": $0.path, "keptTests": $0.keptTests, "removedTests": $0.removedTests,
                    "keptBuilds": $0.keptBuilds, "skippedBuilds": $0.skippedBuilds, "usedSentinel": $0.usedSentinel,
                ] as [String: Any]
            },
            "testPlans": result.testPlans.map {
                ["path": $0.path, "kept": $0.kept, "removed": $0.removed, "usedSentinel": $0.usedSentinel] as [String: Any]
            },
        ]
        let data = try JSONSerialization.data(withJSONObject: object, options: [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes])
        return String(decoding: data, as: UTF8.self)
    }
}
