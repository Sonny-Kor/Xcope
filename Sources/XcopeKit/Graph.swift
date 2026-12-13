import Foundation

/// One graph node = one build unit (an Xcode target or a SwiftPM target).
public struct Node: Hashable, Comparable, Sendable, CustomStringConvertible {
    public enum Kind: String, Sendable { case project, package }

    public let kind: Kind
    /// Container path relative to the repository root, e.g. `App.xcodeproj`, `Packages/Core`
    public let container: String
    public let target: String

    public init(kind: Kind, container: String, target: String) {
        self.kind = kind
        self.container = container
        self.target = target
    }

    public var description: String { "\(container)#\(target)" }

    public static func < (lhs: Node, rhs: Node) -> Bool { lhs.description < rhs.description }
}

/// A rule for the file paths a target "owns".
enum Ownership: Sendable {
    /// Exactly this file
    case file(String)
    /// Everything under this directory
    case directory(String)

    func matches(_ path: String) -> Bool {
        switch self {
        case .file(let file):
            return path == file
        case .directory(let dir):
            return dir.isEmpty || path == dir || path.hasPrefix(dir + "/")
        }
    }

    /// Used to pick the more specific rule when several overlap (e.g. a package root and a target inside it).
    var specificity: Int {
        switch self {
        case .file(let file): return Int.max / 2 + file.count
        case .directory(let dir): return dir.count
        }
    }
}

public struct DependencyGraph: Sendable {
    public private(set) var nodes: Set<Node> = []
    /// node → the nodes it depends on
    public private(set) var dependencies: [Node: Set<Node>] = [:]
    private(set) var ownership: [(Ownership, Node)] = []

    public init() {}

    mutating func add(_ node: Node) {
        nodes.insert(node)
    }

    mutating func addDependency(from node: Node, to dependency: Node) {
        nodes.insert(node)
        nodes.insert(dependency)
        dependencies[node, default: []].insert(dependency)
    }

    mutating func addOwnership(_ rule: Ownership, for node: Node) {
        ownership.append((rule, node))
    }

    /// Nodes that own a file. The most specific rule wins. If several targets share the file, all are returned.
    func owners(of path: String) -> Set<Node> {
        let matched = ownership.filter { $0.0.matches(path) }
        guard let best = matched.map(\.0.specificity).max() else { return [] }
        return Set(matched.filter { $0.0.specificity == best }.map(\.1))
    }

    /// Nodes that depend on each node (reversed edges).
    func dependents() -> [Node: Set<Node>] {
        var reverse: [Node: Set<Node>] = [:]
        for (node, deps) in dependencies {
            for dep in deps { reverse[dep, default: []].insert(node) }
        }
        return reverse
    }

    /// The seed nodes and every node that depends on them, directly or indirectly.
    /// The value is the previous node on the path, used to explain why a node is affected.
    func affected(from seeds: Set<Node>) -> [Node: Node?] {
        let reverse = dependents()
        var visited: [Node: Node?] = [:]
        var queue: [Node] = []
        for seed in seeds.sorted() {
            visited[seed] = .some(nil)
            queue.append(seed)
        }
        var index = 0
        while index < queue.count {
            let current = queue[index]
            index += 1
            for next in (reverse[current] ?? []).sorted() where visited[next] == nil {
                visited[next] = current
                queue.append(next)
            }
        }
        return visited
    }
}
