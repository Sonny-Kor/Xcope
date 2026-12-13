import Foundation

/// Edits the testables and build-for-testing entries of an `.xcscheme` (XML).
///
/// For projects that test through the scheme's Testables instead of a test plan (such as Tuist's generated schemes).
/// If the scheme references test plans, their paths are reported and TestPlan handles them.
final class Scheme {
    struct Reference {
        let element: XMLElement
        let node: Node
    }

    /// Scheme path relative to the repository root
    let path: String
    private let document: XMLDocument
    let testables: [Reference]
    /// Build entries with buildForTesting = "YES"
    let testingBuildEntries: [Reference]
    /// Test plans the scheme references (relative to the repository root)
    let testPlans: [String]
    /// Whether the scheme finds implicit dependencies. Only then are needed dependencies still built after their entries are disabled.
    let buildsImplicitDependencies: Bool

    init(path: String, root: URL) throws {
        self.path = path
        let url = root.appendingPathComponent(path)
        document = try XMLDocument(contentsOf: url, options: [.nodePreserveAll])

        // ReferencedContainer is relative to the folder of the .xcworkspace/.xcodeproj that holds the scheme.
        let base = Scheme.containerBase(of: path)

        func reference(_ element: XMLElement) -> Reference? {
            guard let buildable = element.elements(forName: "BuildableReference").first,
                  let name = buildable.attribute(forName: "BlueprintName")?.stringValue,
                  let container = buildable.attribute(forName: "ReferencedContainer")?.stringValue
            else { return nil }
            let relative = container.hasPrefix("container:") ? String(container.dropFirst("container:".count)) : container
            let containerPath = PathUtil.join(base, relative)
            let kind: Node.Kind = containerPath.hasSuffix(".xcodeproj") ? .project : .package
            return Reference(element: element, node: Node(kind: kind, container: containerPath, target: name))
        }

        let testables = (try document.nodes(forXPath: "/Scheme/TestAction/Testables/TestableReference"))
            .compactMap { $0 as? XMLElement }
            .filter { $0.attribute(forName: "skipped")?.stringValue != "YES" }
        self.testables = testables.compactMap(reference)

        let entries = (try document.nodes(forXPath: "/Scheme/BuildAction/BuildActionEntries/BuildActionEntry"))
            .compactMap { $0 as? XMLElement }
            .filter { $0.attribute(forName: "buildForTesting")?.stringValue == "YES" }
        testingBuildEntries = entries.compactMap(reference)

        testPlans = (try document.nodes(forXPath: "/Scheme/TestAction/TestPlans/TestPlanReference"))
            .compactMap { ($0 as? XMLElement)?.attribute(forName: "reference")?.stringValue }
            .map { $0.hasPrefix("container:") ? String($0.dropFirst("container:".count)) : $0 }
            .map { PathUtil.join(base, $0) }

        let buildAction = try document.nodes(forXPath: "/Scheme/BuildAction").first as? XMLElement
        buildsImplicitDependencies = buildAction?.attribute(forName: "buildImplicitDependencies")?.stringValue != "NO"
    }

    /// `A/App.xcworkspace/xcshareddata/xcschemes/X.xcscheme` → `A`
    static func containerBase(of schemePath: String) -> String {
        var components = schemePath.split(separator: "/").map(String.init)
        while let last = components.popLast() {
            if last.hasSuffix(".xcworkspace") || last.hasSuffix(".xcodeproj") { break }
        }
        return components.joined(separator: "/")
    }

    func remove(testables remove: [Reference]) {
        for reference in remove { reference.element.detach() }
    }

    func disableBuildForTesting(_ entries: [Reference]) {
        for entry in entries {
            entry.element.attribute(forName: "buildForTesting")?.stringValue = "NO"
        }
    }

    func write(root: URL) throws {
        let data = document.xmlData(options: [.nodePrettyPrint])
        try data.write(to: root.appendingPathComponent(path))
    }
}
