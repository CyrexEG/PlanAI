// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "PlanAI",
    products: [
        .library(name: "PlanAICore", targets: ["PlanAICore"])
    ],
    dependencies: [],
    targets: [
        .target(name: "PlanAICore", dependencies: []),
        .testTarget(name: "PlanAICoreTests", dependencies: ["PlanAICore"])
    ]
)
