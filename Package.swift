// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "BlissUIFree",
    platforms: [.iOS(.v18), .macOS(.v15)],
    products: [.library(name: "BlissUIFree", targets: ["BlissUIFree"])],
    targets: [
        .target(name: "BlissUIFree"),
        .testTarget(name: "BlissUIFreeTests", dependencies: ["BlissUIFree"])
    ]
)
