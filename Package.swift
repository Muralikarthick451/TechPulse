// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "TechPulse",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "TechPulse",
            targets: ["TechPulse"]
        ),
    ],
    targets: [
        .target(
            name: "TechPulse",
            path: "Sources"
        ),
    ]
)
