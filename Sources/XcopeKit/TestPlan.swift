import Foundation

/// Edits the test target list of an `.xctestplan` (JSON).
///
/// Unaffected targets are **removed from the list**, not set to `"enabled": false`.
/// A disabled target is still built by build-for-testing, so disabling saves almost no time.
struct TestPlan {
    struct Entry {
        let index: Int
        let name: String
        /// Container path relative to the repository root
        let container: String
        let kind: Node.Kind

        var node: Node { Node(kind: kind, container: container, target: name) }
    }

    /// Test plan path relative to the repository root
    let path: String
    private var object: [String: Any]
    let entries: [Entry]

    init(path: String, root: URL) throws {
        self.path = path
        let data = try Data(contentsOf: root.appendingPathComponent(path))
        guard let object = try JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            throw LoaderError.invalidTestPlan(path)
        }
        self.object = object

        // containerPath is relative to the workspace/project that uses the plan, usually the plan's own folder.
        let base = PathUtil.parent(path)
        var entries: [Entry] = []
        for (index, raw) in (object["testTargets"] as? [[String: Any]] ?? []).enumerated() {
            guard let target = raw["target"] as? [String: Any],
                  let name = target["name"] as? String,
                  let containerPath = target["containerPath"] as? String
            else { continue }
            let relative = containerPath.hasPrefix("container:")
                ? String(containerPath.dropFirst("container:".count))
                : containerPath
            let container = PathUtil.join(base, relative)
            let kind: Node.Kind = container.hasSuffix(".xcodeproj") ? .project : .package
            entries.append(Entry(index: index, name: name, container: container, kind: kind))
        }
        self.entries = entries
    }

    /// Renders the JSON without the targets at the given indexes. Entries it cannot parse are left alone.
    func rendered(removing remove: Set<Int>) throws -> Data {
        var copy = object
        let targets = object["testTargets"] as? [[String: Any]] ?? []
        copy["testTargets"] = targets.enumerated().filter { !remove.contains($0.offset) }.map(\.element)
        return try JSONSerialization.data(
            withJSONObject: copy,
            options: [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        )
    }
}
