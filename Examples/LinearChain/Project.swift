import ProjectDescription

// A single chain: App → Feature → Domain → Data → Core.
// Every module has its own unit test target.
let modules = ["Feature", "Domain", "Data", "Core"]

func module(_ name: String, dependsOn next: String?) -> [Target] {
    [
        .target(
            name: name,
            destinations: .iOS,
            product: .framework,
            bundleId: "dev.xcope.example.\(name)",
            deploymentTargets: .iOS("17.0"),
            sources: ["Modules/\(name)/Sources/**"],
            dependencies: next.map { [.target(name: $0)] } ?? []
        ),
        .target(
            name: "\(name)Tests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.xcope.example.\(name)Tests",
            deploymentTargets: .iOS("17.0"),
            sources: ["Modules/\(name)/Tests/**"],
            dependencies: [.target(name: name)]
        ),
    ]
}

let project = Project(
    name: "LinearChain",
    targets: [
        .target(
            name: "App",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.xcope.example.App",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .default,
            sources: ["App/Sources/**"],
            dependencies: [.target(name: "Feature")]
        ),
        .target(
            name: "AppTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.xcope.example.AppTests",
            deploymentTargets: .iOS("17.0"),
            sources: ["App/Tests/**"],
            dependencies: [.target(name: "App")]
        ),
    ] + zip(modules, modules.dropFirst().map(Optional.some) + [nil]).flatMap { module($0, dependsOn: $1) },
    schemes: [
        .scheme(
            name: "LinearChain",
            shared: true,
            buildAction: .buildAction(targets: ["App"]),
            testAction: .testPlans(["LinearChain.xctestplan"]),
            runAction: .runAction(executable: "App")
        ),
    ]
)
