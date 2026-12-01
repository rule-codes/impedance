// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "impedance",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Impedance", targets: ["Impedance"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/force", branch: "main"),
        .package(url: "https://github.com/rule-codes/velocity", branch: "main"),
        .package(url: "https://github.com/rule-codes/pressure", branch: "main"),
        .package(url: "https://github.com/rule-codes/flow", branch: "main"),
        .package(url: "https://github.com/rule-codes/density", branch: "main"),
    ],
    targets: [
        .target(
            name: "Impedance",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Force", package: "force"),
                .product(name: "Velocity", package: "velocity"),
                .product(name: "Pressure", package: "pressure"),
                .product(name: "Flow", package: "flow"),
                .product(name: "Density", package: "density"),
            ]
        ),
        .testTarget(
            name: "Impedance Tests",
            dependencies: [
                .target(name: "Impedance")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
