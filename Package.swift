// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "byte",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Byte", targets: ["Byte"]),

        .library(name: "Byte Foundation Integration", targets: ["Byte Foundation Integration"]),
        .library(name: "Byte Test Support", targets: ["Byte Test Support"]),
        .library(name: "Byte Collection Test Support", targets: ["Byte Collection Test Support"]),
    ],
    traits: [
        .trait(name: "BitPattern", description: "BitPattern integration"),

        .trait(name: "Ownership", description: "Borrowed byte access through a read-only span"),
        .trait(name: "Collection", description: "Absorbed Collection integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/bit-pattern", branch: "main"),

        .package(url: "https://github.com/rule-codes/ownership", branch: "main"),

        .package(url: "https://github.com/rule-codes/carrier", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/bit",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/index",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/finite",
            branch: "main",
            traits: ["Tagged"]
        ),
        .package(
            url: "https://github.com/rule-codes/ordinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/collection", branch: "main"),
        .package(url: "https://github.com/rule-codes/iterator", branch: "main"),
    ],
    targets: [
        .testTarget(
            name: "Decision Byte Bit Tests",
            dependencies: [
                .target(name: "Byte"), .product(name: "Bit", package: "bit"),
                .product(name: "Bit Pattern", package: "bit-pattern"),
            ],
            path: "Tests/Decision Byte Bit Tests"
        ),

        .target(
            name: "Byte",
            dependencies: [
                .product(name: "Bit Pattern", package: "bit-pattern"),

                .product(name: "Ownership", package: "ownership"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Bit", package: "bit"),
                .product(name: "Index", package: "index"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Collection", package: "collection"),
            ],
            path: "Sources/Byte"
        ),

        .target(
            name: "Byte Foundation Integration",
            dependencies: [
                .target(name: "Byte")
            ],
            path: "Sources/Byte Foundation Integration"
        ),
        .target(
            name: "Byte Test Support",
            dependencies: [
                .target(name: "Byte")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Byte Tests",
            dependencies: [
                .target(name: "Byte"),
                .product(name: "Bit", package: "bit"),
                .target(name: "Byte Test Support"),
                .target(name: "Byte Foundation Integration"),
            ],
            path: "Tests/Byte Tests"
        ),
        .testTarget(
            name: "Consolidated Byte Carrier Tests",
            dependencies: [
                .target(name: "Byte"), .product(name: "Carrier", package: "carrier"),
            ],
            path: "Tests/Consolidated swift-byte-carrier"
        ),
        .testTarget(
            name: "Absorbed swift-byte-collection Byte Collection Tests",
            dependencies: [
                .target(name: "Byte"), .target(name: "Byte Collection Test Support"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Collection", package: "collection"),
                .product(name: "Iterator", package: "iterator"),
            ],
            path: "Tests/Absorbed/swift-byte-collection/Byte Collection Tests"
        ),
        .target(
            name: "Byte Collection Test Support",
            dependencies: [
                .target(name: "Byte"),
                .product(name: "Carrier", package: "carrier"),
            ],
            path: "Tests/Absorbed/swift-byte-collection/Support"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin].contains(target.type) {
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
