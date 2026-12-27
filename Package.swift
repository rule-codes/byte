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
        .library(name: "Byte Test Support", targets: ["Byte Test Support"]),
    ],
    traits: [
        .trait(name: "Ownership", description: "Borrowed byte access through a read-only span"),
        .trait(name: "Collection", description: "Absorbed Collection integration"),
    ],
    dependencies: [

        .package(url: "https://github.com/rule-codes/ownership", branch: "main"),

        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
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
        .target(
            name: "Byte",
            dependencies: [
                .product(name: "Bit Pattern", package: "bit"),

                .product(name: "Ownership", package: "ownership", condition: .when(traits: ["Ownership"])),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Bit", package: "bit"),
                .product(name: "Index", package: "index"),
                .product(name: "Finite", package: "finite"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Collection", package: "collection", condition: .when(traits: ["Collection"])),
            ],
            path: "Sources/Byte"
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
                .target(name: "Byte Test Support"),
                .product(name: "Bit", package: "bit"),
                .product(name: "Bit Pattern", package: "bit"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Collection", package: "collection", condition: .when(traits: ["Collection"])),
                .product(name: "Finite", package: "finite"),
                .product(name: "Iterator", package: "iterator", condition: .when(traits: ["Collection"])),
            ],
            path: "Tests/Byte Tests"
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
