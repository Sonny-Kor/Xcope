import ProjectDescription

/// One Tuist project per module: a framework and its unit test target.
public func module(_ name: String, dependencies: [String] = []) -> Project {
    Project(
        name: name,
        targets: [
            .target(
                name: name,
                destinations: .iOS,
                product: .framework,
                bundleId: "dev.xcope.example.\(name)",
                deploymentTargets: .iOS("17.0"),
                sources: ["Sources/**"],
                dependencies: dependencies.map { .project(target: $0, path: "../\($0)") }
            ),
            .target(
                name: "\(name)Tests",
                destinations: .iOS,
                product: .unitTests,
                bundleId: "dev.xcope.example.\(name)Tests",
                deploymentTargets: .iOS("17.0"),
                sources: ["Tests/**"],
                dependencies: [.target(name: name)]
            ),
        ]
    )
}
