// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "TechPulse",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .executable(
            name: "TechPulse",
            targets: ["TechPulse"]
        ),
    ],
    targets: [
        .executableTarget(
            name: "TechPulse",
            path: "Sources"
        ),
    ]
)
