// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ADG-AppLovin-iOS-Adapter",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "ADGAppLovinAdapter",
            type: .static,
            targets: ["ADGAppLovinAdapterTarget"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/AdGeneration/ADG-iOS-SDK.git",
            "2.43.0"..<"7.0.0"
        ),
        .package(
            url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git",
            exact: "13.7.1"
        ),
    ],
    targets: [
        .target(
            name: "ADGAppLovinAdapterTarget",
            dependencies: [
                .target(name: "ADGAppLovinAdapter"),
                .product(name: "ADG", package: "ADG-iOS-SDK"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
            ],
            path: "ADGAppLovinAdapterTarget"
        ),
        .binaryTarget(
            name: "ADGAppLovinAdapter",
            url: "https://github.com/AdGeneration/ADG-AppLovin-iOS-Adapter/releases/download/13.7.100/ADGAppLovin.xcframework.zip",
            checksum: "cf27a256ab19433ec63ce37b7b275db804d58de9c985ecc58d424c803b29744c"
        ),
    ]
)
