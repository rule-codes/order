// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "order",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Order", targets: ["Order"]),

        .library(name: "Order Foundation Integration", targets: ["Order Foundation Integration"]),
        .library(name: "Order Test Support", targets: ["Order Test Support"]),
    ],
    traits: [
        .trait(name: "Property", description: "Property integration"),
        .trait(name: "Finite", description: "Finite integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/index", branch: "main"),
        .package(url: "https://github.com/rule-codes/finite", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/property",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/pair",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "Order",
            dependencies: [
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Index", package: "index"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Pair", package: "pair"),
                .product(name: "Property", package: "property"),
            ],
            path: "Sources/Order"
        ),

        .target(
            name: "Order Foundation Integration",
            dependencies: [
                .target(name: "Order")
            ],
            path: "Sources/Order Foundation Integration"
        ),
        .target(
            name: "Order Test Support",
            dependencies: [
                .target(name: "Order"),
                .product(name: "Property Test Support", package: "property"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Order Tests",
            dependencies: [
                .target(name: "Order"),
                .target(name: "Order Test Support"),
                .product(name: "Property", package: "property"),
            ],
            path: "Tests/Order Tests"
        ),
        .testTarget(
            name: "Order Finite Tests",
            dependencies: [
                .target(name: "Order"),
                .target(name: "Order Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Index", package: "index"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Order Finite Tests"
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
