// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Kilohinta",
    products: [
        .library(name: "Kilohinta", targets: ["Kilohinta"])
    ],
    targets: [
        .target(name: "Kilohinta"),
        .testTarget(name: "KilohintaTests", dependencies: ["Kilohinta"]),
    ]
)
