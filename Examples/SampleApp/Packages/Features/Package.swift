// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Features",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "FeatureHome", targets: ["FeatureHome"]),
        .library(name: "FeatureSetting", targets: ["FeatureSetting"]),
    ],
    dependencies: [
        .package(path: "../Core"),
    ],
    targets: [
        .target(name: "FeatureHome", dependencies: [.product(name: "Core", package: "Core")]),
        .target(name: "FeatureSetting", dependencies: [.product(name: "Network", package: "Core")]),
        .testTarget(name: "FeatureHomeTests", dependencies: ["FeatureHome"]),
        .testTarget(name: "FeatureSettingTests", dependencies: ["FeatureSetting"]),
    ]
)
