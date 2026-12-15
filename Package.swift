// swift-tools-version:5.9

import PackageDescription

let mainURL = "https://sf3-fe-tos.pglstatp-toutiao.com/obj/csj-sdk-static/Public"

let package = Package(
    name: "GMGdtAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(
            name: "GMGdtAdapter",
            targets: ["GMGdtAdapter"]
        )
    ],
    dependencies: [
        .package(url: "git@github.com:volcengine/Ads-CN.git", from: "8.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "GMGdtAdapter",
            url: "\(mainURL)/CSJMGdtAdapter/4.16.12.1/CSJMGdtAdapter.zip",
            checksum: "adfc75b5a993a45d34632a059d33ae0bb507ba5f8bce77af3f9424c3a194f2a0"
        ),
        .testTarget(
            name: "GMGdtAdapterTests",
            dependencies: ["GMGdtAdapter"]
        )
    ]
)
