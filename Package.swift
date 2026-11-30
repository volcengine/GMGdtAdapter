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
        .package(url: "git@github.com:volcengine/Ads-CN.git", from: "7.8.15")
    ],
    targets: [
        .binaryTarget(
            name: "GMGdtAdapter",
            url: "\(mainURL)/CSJMGdtAdapter/4.16.10.0/CSJMGdtAdapter.zip",
            checksum: "28fa241f5438bda501b2d268563aa1e4d85156381e38f28a98e58b523a8e3b5b"
        ),
        .testTarget(
            name: "GMGdtAdapterTests",
            dependencies: ["GMGdtAdapter"]
        )
    ]
)
