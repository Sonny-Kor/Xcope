import Foundation

public struct AnalysisRequest: Sendable {
    public var root: URL
    public var base: String
    public var head: String
    /// Test plan paths relative to the repository root
    public var testPlans: [String]
    /// `.xcscheme` paths relative to the repository root
    public var schemes: [String]
    public var dryRun: Bool
    /// If set, used instead of git diff.
    public var changedFiles: [String]?

    public init(root: URL, base: String, head: String = "HEAD", testPlans: [String], schemes: [String] = [], dryRun: Bool = false, changedFiles: [String]? = nil) {
        self.root = root
        self.base = base
        self.head = head
        self.testPlans = testPlans
        self.schemes = schemes
        self.dryRun = dryRun
        self.changedFiles = changedFiles
    }
}

public struct TestPlanChange: Sendable {
    public let path: String
    public let kept: [String]
    public let removed: [String]
    public let usedSentinel: Bool
}

public struct SchemeChange: Sendable {
    public let path: String
    public let keptTests: [String]
    public let removedTests: [String]
    /// Build entries whose buildForTesting was turned off
    public let skippedBuilds: [String]
    public let keptBuilds: [String]
    public let usedSentinel: Bool
}

public struct AnalysisResult: Sendable {
    public let changedFiles: [String]
    /// Non-nil means a full run (nothing is edited)
    public let fullRunReason: String?
    /// Changed file → targets that own it
    public let owners: [String: [Node]]
    public let unownedFiles: [String]
    public let ignoredFiles: [String]
    /// Affected target → the target that made it affected (nil for a seed)
    public let affected: [Node: Node?]
    public let testPlans: [TestPlanChange]
    public let schemes: [SchemeChange]

    /// Returns why a target is affected, as a chain such as `Network → Core → FeatureHome`.
    public func chain(to node: Node) -> [Node] {
        var chain: [Node] = [node]
        var current = node
        while let previous = affected[current], let previous {
            chain.insert(previous, at: 0)
            current = previous
        }
        return chain
    }
}

public enum Analyzer {
    public static func run(_ request: AnalysisRequest) throws -> AnalysisResult {
        let root = request.root
        let config = try Config.load(root: root)

        let rawChanged = try request.changedFiles
            ?? Git.changedFiles(base: request.base, head: request.head, in: root)
        let ignored = rawChanged.filter { path in config.ignorePatterns.contains { Glob.matches($0, path) } }
        let changed = rawChanged.filter { !ignored.contains($0) }

        func fullRun(_ reason: String) -> AnalysisResult {
            AnalysisResult(
                changedFiles: rawChanged, fullRunReason: reason, owners: [:], unownedFiles: [],
                ignoredFiles: ignored, affected: [:], testPlans: [], schemes: []
            )
        }

        // 1. Changes the graph cannot reason about mean a full run
        let fullRunPatterns = Config.builtInFullRunPatterns + config.fullRunPatterns
        for file in changed {
            if let pattern = fullRunPatterns.first(where: { Glob.matches($0, file) }) {
                return fullRun("\(file) changed (rule: \(pattern))")
            }
        }

        // 2. Build the dependency graph
        let discovery = Discovery.scan(root: root)
        let packages = try discovery.packages.map { try SwiftPackageLoader.load(packageDirectory: $0, root: root) }
        let projects = try discovery.projects.map { try XcodeProjectLoader.load(projectPath: $0, root: root) }
        let graph = GraphBuilder.build(packages: packages, projects: projects)

        // 3. Changed files → seed nodes
        var owners: [String: [Node]] = [:]
        var unowned: [String] = []
        var seeds: Set<Node> = []
        for file in changed {
            var found = graph.owners(of: file)

            // A changed Package.swift affects every target in that package.
            let fileName = (file as NSString).lastPathComponent
            if fileName == "Package.swift" {
                let dir = PathUtil.parent(file)
                found.formUnion(graph.nodes.filter { $0.kind == .package && $0.container == dir })
            }
            // A changed Tuist Project.swift affects every target of the project generated in that folder.
            if fileName == "Project.swift" {
                let dir = PathUtil.parent(file)
                found.formUnion(graph.nodes.filter { $0.kind == .project && PathUtil.parent($0.container) == dir })
            }
            for (pattern, targetNames) in config.extraOwners where Glob.matches(pattern, file) {
                found.formUnion(graph.nodes.filter { targetNames.contains($0.target) })
            }

            if found.isEmpty {
                unowned.append(file)
            } else {
                owners[file] = found.sorted()
                seeds.formUnion(found)
            }
        }

        if config.unownedFiles == "full", let first = unowned.first {
            return fullRun("\(first) belongs to no target (unownedFiles: full)")
        }

        let affected = graph.affected(from: seeds)

        // 4. Schemes: remove unaffected testables and turn off buildForTesting for unaffected build entries.
        var schemeChanges: [SchemeChange] = []
        var planPaths = request.testPlans
        for schemePath in request.schemes {
            let scheme = try Scheme(path: schemePath, root: root)
            planPaths += scheme.testPlans.filter { !planPaths.contains($0) }

            var keep = scheme.testables.filter { affected[$0.node] != nil }
            var usedSentinel = false
            if keep.isEmpty, let sentinel = config.sentinel,
               let reference = scheme.testables.first(where: { $0.node.target == sentinel }) {
                keep = [reference]
                usedSentinel = true
            }
            if keep.isEmpty, !scheme.testables.isEmpty {
                // An empty Testables list makes xcodebuild fail, so leave the scheme as is.
                schemeChanges.append(SchemeChange(
                    path: schemePath, keptTests: scheme.testables.map(\.node.target), removedTests: [],
                    skippedBuilds: [], keptBuilds: scheme.testingBuildEntries.map(\.node.target), usedSentinel: false
                ))
                continue
            }
            let keptTargets = Set(keep.map(\.node))
            let removedTests = scheme.testables.filter { !keptTargets.contains($0.node) }

            // Only disable entries when the scheme builds implicit dependencies; Xcode then builds whatever the kept tests need.
            var skippedBuilds: [Scheme.Reference] = []
            if scheme.buildsImplicitDependencies {
                skippedBuilds = scheme.testingBuildEntries.filter { affected[$0.node] == nil && !keptTargets.contains($0.node) }
            }
            let skippedSet = Set(skippedBuilds.map(\.node))
            let keptBuilds = scheme.testingBuildEntries.filter { !skippedSet.contains($0.node) }

            if !request.dryRun {
                scheme.remove(testables: removedTests)
                scheme.disableBuildForTesting(skippedBuilds)
                try scheme.write(root: root)
            }
            schemeChanges.append(SchemeChange(
                path: schemePath,
                keptTests: keep.map(\.node.target),
                removedTests: removedTests.map(\.node.target),
                skippedBuilds: skippedBuilds.map(\.node.target),
                keptBuilds: keptBuilds.map(\.node.target),
                usedSentinel: usedSentinel
            ))
        }

        // 5. Remove unaffected targets from test plans
        var changes: [TestPlanChange] = []
        for planPath in planPaths {
            let plan = try TestPlan(path: planPath, root: root)
            var keep = plan.entries.filter { affected[$0.node] != nil }
            var usedSentinel = false
            if keep.isEmpty, let sentinel = config.sentinel,
               let entry = plan.entries.first(where: { $0.name == sentinel }) {
                keep = [entry]
                usedSentinel = true
            }

            let keptIndexes = Set(keep.map(\.index))
            let removed = plan.entries.filter { !keptIndexes.contains($0.index) }

            if keep.isEmpty, !plan.entries.isEmpty {
                // An empty plan makes xcodebuild fail, so leave it as is.
                changes.append(TestPlanChange(
                    path: planPath, kept: plan.entries.map(\.name), removed: [], usedSentinel: false
                ))
                continue
            }

            if !request.dryRun {
                let data = try plan.rendered(removing: Set(removed.map(\.index)))
                try data.write(to: root.appendingPathComponent(planPath))
            }
            changes.append(TestPlanChange(
                path: planPath, kept: keep.map(\.name), removed: removed.map(\.name), usedSentinel: usedSentinel
            ))
        }

        return AnalysisResult(
            changedFiles: rawChanged, fullRunReason: nil, owners: owners, unownedFiles: unowned,
            ignoredFiles: ignored, affected: affected, testPlans: changes, schemes: schemeChanges
        )
    }
}

/// Finds `.xcodeproj` bundles and `Package.swift` files in the repository.
enum Discovery {
    static let skippedDirectories: Set<String> = [
        ".git", ".build", ".swiftpm", "DerivedData", "SourcePackages", "Pods", "Carthage", "node_modules",
    ]

    static func scan(root: URL) -> (projects: [String], packages: [String]) {
        var projects: [String] = []
        var packages: [String] = []
        let keys: [URLResourceKey] = [.isDirectoryKey]
        guard let enumerator = FileManager.default.enumerator(at: root, includingPropertiesForKeys: keys) else {
            return ([], [])
        }
        for case let url as URL in enumerator {
            let name = url.lastPathComponent
            let isDirectory = (try? url.resourceValues(forKeys: Set(keys)).isDirectory) ?? false
            if isDirectory {
                if skippedDirectories.contains(name) {
                    enumerator.skipDescendants()
                } else if url.pathExtension == "xcodeproj" {
                    projects.append(PathUtil.relative(url.path, to: root))
                    enumerator.skipDescendants()
                } else if url.pathExtension == "xcworkspace" {
                    enumerator.skipDescendants()
                }
            } else if name == "Package.swift" {
                packages.append(PathUtil.parent(PathUtil.relative(url.path, to: root)))
            }
        }
        return (projects.sorted(), packages.sorted())
    }
}

enum GraphBuilder {
    static func build(packages: [SwiftPackage], projects: [XcodeProject]) -> DependencyGraph {
        var graph = DependencyGraph()
        let packagesByDirectory = Dictionary(packages.map { ($0.directory, $0) }, uniquingKeysWith: { a, _ in a })

        func productNodes(_ product: String, in package: SwiftPackage) -> [Node] {
            (package.products[product] ?? []).map { Node(kind: .package, container: package.directory, target: $0) }
        }

        for package in packages {
            let localNames = Set(package.targets.map(\.name))
            let dependencyPackages = package.localDependencies.values.compactMap { packagesByDirectory[$0] }

            for target in package.targets {
                let node = Node(kind: .package, container: package.directory, target: target.name)
                graph.add(node)
                graph.addOwnership(.directory(PathUtil.join(package.directory, target.path)), for: node)

                for name in target.localTargets {
                    graph.addDependency(from: node, to: Node(kind: .package, container: package.directory, target: name))
                }
                for name in target.byName {
                    if localNames.contains(name) {
                        graph.addDependency(from: node, to: Node(kind: .package, container: package.directory, target: name))
                    } else {
                        for dependency in dependencyPackages {
                            for dep in productNodes(name, in: dependency) { graph.addDependency(from: node, to: dep) }
                        }
                    }
                }
                for product in target.products {
                    // A product's package is the identity (lowercased folder name). Remote packages are not found and skipped.
                    let candidates: [SwiftPackage]
                    if let identity = product.package, let dir = package.localDependencies[identity],
                       let dependency = packagesByDirectory[dir] {
                        candidates = [dependency]
                    } else if product.package == nil {
                        candidates = dependencyPackages
                    } else {
                        candidates = dependencyPackages.filter { $0.identity == product.package }
                    }
                    for dependency in candidates {
                        for dep in productNodes(product.name, in: dependency) { graph.addDependency(from: node, to: dep) }
                    }
                }
            }
        }

        for project in projects {
            let byID = Dictionary(project.targets.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })
            for target in project.targets {
                let node = Node(kind: .project, container: project.path, target: target.name)
                graph.add(node)
                for file in target.files { graph.addOwnership(.file(file), for: node) }
                for dir in target.directories { graph.addOwnership(.directory(dir), for: node) }

                for id in target.targetDependencies {
                    if let dependency = byID[id] {
                        graph.addDependency(from: node, to: Node(kind: .project, container: project.path, target: dependency.name))
                    }
                }
                for product in target.packageProducts {
                    // Xcode 15+ local package references name the package exactly; otherwise (Tuist, older projects) match by product name.
                    let candidates = product.packageDirectory.flatMap { packagesByDirectory[$0] }.map { [$0] } ?? packages
                    for package in candidates {
                        for dep in productNodes(product.name, in: package) { graph.addDependency(from: node, to: dep) }
                    }
                }
            }
        }

        // Dependencies between projects. Tuist multi-project setups have no PBXTargetDependency;
        // they only link another project's product (e.g. Core.framework), an implicit dependency.
        var producers: [String: [Node]] = [:]
        for project in projects {
            for target in project.targets {
                guard let product = target.productPath else { continue }
                producers[product, default: []].append(Node(kind: .project, container: project.path, target: target.name))
            }
        }
        for project in projects {
            for target in project.targets {
                let node = Node(kind: .project, container: project.path, target: target.name)
                for product in target.linkedProducts {
                    for producer in producers[product] ?? [] where producer != node {
                        graph.addDependency(from: node, to: producer)
                    }
                }
                for dependency in target.crossProjectDependencies {
                    let other = Node(kind: .project, container: dependency.project, target: dependency.target)
                    if graph.nodes.contains(other) { graph.addDependency(from: node, to: other) }
                }
            }
        }
        return graph
    }
}
