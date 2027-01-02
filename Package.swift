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
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Order",
            dependencies: [
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Finite"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["Finite"])),
                .product(name: "Index", package: "index", condition: .when(traits: ["Finite"])),
                .product(name: "Finite", package: "finite", condition: .when(traits: ["Finite"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Finite"])),
                .product(name: "Pair", package: "pair"),
                .product(name: "Property", package: "property"),
            ],
            path: "Sources/Order"
        ),

        .target(
            name: "Order Test Support",
            dependencies: [.target(name: "Order")],
            path: "Tests/Support"
        ),

        .testTarget(
            name: "Order Tests",
            dependencies: [
                .target(name: "Order"),
                .target(name: "Order Test Support"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Finite"])),
                .product(name: "Finite", package: "finite", condition: .when(traits: ["Finite"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["Finite"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ],
            path: "Tests/Order Tests"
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
