// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "HelloWorldMac",
    platforms: [
        .macOS(.v13)
    ],
    targets: [
        .target(
            name: "HelloWorldCore",
            path: "Sources/HelloWorldCore"
        ),
        .executableTarget(
            name: "HelloWorldMac",
            dependencies: ["HelloWorldCore"],
            path: "Sources/HelloWorldMac"
        ),
        .testTarget(
            name: "HelloWorldCoreTests",
            dependencies: ["HelloWorldCore"],
            path: "Tests/HelloWorldCoreTests"
        )
    ]
)
