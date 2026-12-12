// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "HelloWorldMac",
    platforms: [
        .macOS(.v13)
    ],
    targets: [
        .executableTarget(
            name: "HelloWorldMac",
            path: "Sources/HelloWorldMac"
        )
    ]
)
