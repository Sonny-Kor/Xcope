// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Xcope",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "xcope", targets: ["xcope"]),
        .library(name: "XcopeKit", targets: ["XcopeKit"]),
    ],
    targets: [
        .target(name: "XcopeKit"),
        .executableTarget(name: "xcope", dependencies: ["XcopeKit"]),
        .testTarget(name: "XcopeKitTests", dependencies: ["XcopeKit"]),
    ]
)
