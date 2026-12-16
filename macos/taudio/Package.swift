// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "taudio",
    platforms: [
        .macOS("10.14")
    ],
    products: [
        .library(name: "taudio", targets: ["taudio"])
    ],
    dependencies: [
        // Flutter 工具生成的本地包，构建时由宿主 App 提供。
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "taudio",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            path: "Sources/taudio"
        )
    ]
)
