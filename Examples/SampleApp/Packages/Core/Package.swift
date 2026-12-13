// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Core",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "Network", targets: ["Network"]),
        .library(name: "Core", targets: ["Core"]),
    ],
    targets: [
        .target(name: "Network"),
        .target(name: "Core", dependencies: ["Network"]),
        .testTarget(name: "NetworkTests", dependencies: ["Network"]),
        .testTarget(name: "CoreTests", dependencies: ["Core"]),
    ]
)
