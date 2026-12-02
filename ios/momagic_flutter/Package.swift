// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "momagic_flutter",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(
            name: "momagic-flutter",
            targets: ["momagic_flutter"]
        )
    ],
    dependencies: [
        .package(
            name: "FlutterFramework",
            path: "../FlutterFramework"
        ),
        .package(
            url: "https://github.com/iZooto-App-Push/Momagic-XCFramework.git",
            from: "1.0.3"
        ),
    ],
    targets: [
        .target(
            name: "momagic_flutter",
            dependencies: [
                .product(
                    name: "FlutterFramework",
                    package: "FlutterFramework"
                ),
                .product(
                    name: "MomagiciOSSDK",
                    package: "Momagic-XCFramework"
                ),
            ],
            path: "Sources/momagic_flutter",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
