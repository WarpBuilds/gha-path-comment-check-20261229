// swift-tools-version: 5.9
import PackageDescription
let package = Package(
    name: "App",
    platforms: [.iOS(.v16)],
    products: [.library(name: "App", targets: ["App"])],
    dependencies: [.package(url: "https://github.com/apple/swift-atomics.git", exact: "1.2.0")],
    targets: [
        .target(name: "App", dependencies: [.product(name: "Atomics", package: "swift-atomics")]),
        .testTarget(name: "AppTests", dependencies: ["App"])
    ]
)
