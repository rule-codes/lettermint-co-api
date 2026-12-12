// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "lettermint-co-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Lettermint API", targets: ["Lettermint API"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/lettermint", branch: "main", traits: ["HTTPClient"])
    ],
    targets: [
        .target(
            name: "Lettermint API",
            dependencies: [
                .product(name: "Lettermint", package: "lettermint"),
                .product(name: "Lettermint HTTP Client", package: "lettermint"),
            ]
        )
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
