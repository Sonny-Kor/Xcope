import Testing
@testable import XcopeKit

@Suite struct GlobTests {
    @Test(arguments: [
        ("**/*.pbxproj", "App.xcodeproj/project.pbxproj", true),
        ("**/Package.resolved", "Package.resolved", true),
        ("**/Package.resolved", "App.xcworkspace/xcshareddata/swiftpm/Package.resolved", true),
        ("**/ci_scripts/**", "ci_scripts/ci_post_clone.sh", true),
        ("docs/*.md", "docs/a/b.md", false),
        ("docs/**", "docs/a/b.md", true),
        ("**/*.md", "Sources/Core.swift", false),
    ])
    func matches(pattern: String, path: String, expected: Bool) {
        #expect(Glob.matches(pattern, path) == expected)
    }
}

@Suite struct PathTests {
    @Test func normalize() {
        #expect(PathUtil.join("Packages/Features", "../Core") == "Packages/Core")
        #expect(PathUtil.join("", "App/Sources") == "App/Sources")
        #expect(PathUtil.parent("a/b/c.swift") == "a/b")
        #expect(PathUtil.parent("c.swift") == "")
    }
}

@Suite struct GraphTests {
    let network = Node(kind: .package, container: "Packages/Core", target: "Network")
    let core = Node(kind: .package, container: "Packages/Core", target: "Core")
    let coreTests = Node(kind: .package, container: "Packages/Core", target: "CoreTests")
    let app = Node(kind: .project, container: "App.xcodeproj", target: "App")

    func graph() -> DependencyGraph {
        var graph = DependencyGraph()
        graph.addDependency(from: core, to: network)
        graph.addDependency(from: coreTests, to: core)
        graph.addDependency(from: app, to: core)
        graph.addOwnership(.directory("Packages/Core/Sources/Network"), for: network)
        graph.addOwnership(.directory("Packages/Core/Sources/Core"), for: core)
        graph.addOwnership(.file("App/AppDelegate.swift"), for: app)
        return graph
    }

    @Test func ownersPickMostSpecificRule() {
        var g = graph()
        g.addOwnership(.directory("Packages/Core"), for: coreTests)
        #expect(g.owners(of: "Packages/Core/Sources/Network/API.swift") == [network])
        #expect(g.owners(of: "Packages/Core/Other.swift") == [coreTests])
        #expect(g.owners(of: "README.md").isEmpty)
    }

    @Test func affectedFollowsReverseEdges() {
        let affected = graph().affected(from: [network])
        #expect(Set(affected.keys) == [network, core, coreTests, app])
        #expect(affected[coreTests] == .some(core))
    }

    @Test func leafChangeDoesNotSpreadDownward() {
        let affected = graph().affected(from: [app])
        #expect(Set(affected.keys) == [app])
    }
}

@Suite struct SchemeTests {
    @Test func containerBase() {
        #expect(Scheme.containerBase(of: "MyApp.xcworkspace/xcshareddata/xcschemes/A.xcscheme") == "")
        #expect(Scheme.containerBase(of: "Projects/App/App.xcodeproj/xcshareddata/xcschemes/A.xcscheme") == "Projects/App")
    }
}
