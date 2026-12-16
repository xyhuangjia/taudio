// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "taudio",
    platforms: [
        .iOS("12.0")
    ],
    products: [
        .library(name: "taudio", targets: ["taudio"])
    ],
    dependencies: [
        // Flutter 工具生成的本地包，构建时由宿主 App 提供。
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        // flutter_sound_core 10.3.8 的源码取自
        // https://github.com/canardoux/flutter_sound_core 的 10.3.8 tag。
        // 上游只提供 CocoaPods podspec，SwiftPM 无法直接消费，因此作为同包的
        // 内部 target 一起编译；版本升级时需同步更新这里和源文件。
        .target(
            name: "flutter_sound_core",
            path: "Sources/flutter_sound_core",
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include/flutter_sound_core")
            ],
            cxxSettings: [
                .headerSearchPath("include/flutter_sound_core")
            ],
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("MediaPlayer")
            ]
        ),
        .target(
            name: "taudio",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "flutter_sound_core"
            ],
            path: "Sources/taudio",
            resources: [
                .process("Resources/PrivacyInfo.xcprivacy")
            ],
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include/taudio")
            ],
            cxxSettings: [
                .headerSearchPath("include/taudio")
            ],
            linkerSettings: [
                .linkedFramework("AVFoundation")
            ]
        )
    ]
)
