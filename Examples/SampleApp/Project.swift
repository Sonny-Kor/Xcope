import ProjectDescription

let project = Project(
    name: "SampleApp",
    packages: [
        .local(path: "Packages/Core"),
        .local(path: "Packages/Features"),
    ],
    targets: [
        .target(
            name: "SampleApp",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.example.SampleApp",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .default,
            sources: ["App/Sources/**"],
            dependencies: [
                .package(product: "FeatureHome"),
                .package(product: "FeatureSetting"),
            ]
        ),
        .target(
            name: "AppTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.example.SampleAppTests",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .default,
            sources: ["AppTests/Sources/**"],
            dependencies: [.target(name: "SampleApp")]
        ),
    ],
    schemes: [
        .scheme(
            name: "SampleApp",
            shared: true,
            buildAction: .buildAction(targets: ["SampleApp"]),
            testAction: .testPlans(["SampleApp.xctestplan"]),
            runAction: .runAction(executable: "SampleApp")
        ),
    ]
)
