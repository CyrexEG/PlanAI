// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "PlanAI",
    products: [
        .executable(name: "PlanAI", targets: ["PlanAI"])
    ],
    targets: [
        .executableTarget(
            name: "PlanAI"),
        .testTarget(
            name: "PlanAITests",
            dependencies: ["PlanAI"])
    ]
)
