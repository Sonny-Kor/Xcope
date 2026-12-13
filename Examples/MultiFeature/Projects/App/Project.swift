import ProjectDescription

let features = ["FeatureHome", "FeatureProfile", "FeatureSettings"]

let project = Project(
    name: "App",
    targets: [
        .target(
            name: "App",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.xcope.example.MultiFeature",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .default,
            sources: ["Sources/**"],
            dependencies: features.map { .project(target: $0, path: "../\($0)") }
        ),
        .target(
            name: "AppTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.xcope.example.MultiFeatureTests",
            deploymentTargets: .iOS("17.0"),
            sources: ["Tests/**"],
            dependencies: [.target(name: "App")]
        ),
    ]
)
