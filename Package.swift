// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ItemLens",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        .library(name: "ItemLensCore", targets: ["ItemLensCore"])
    ],
    targets: [
        .target(name: "ItemLensCore", path: "Sources/ItemLensCore"),
        .testTarget(name: "ItemLensCoreTests", dependencies: ["ItemLensCore"], path: "Tests/ItemLensCoreTests")
    ]
)
