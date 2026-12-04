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
            checksum: "9a1ef6557a474acd72e8fb18004b53ee77db02f269b1f39ab6293c294af3baaa"
        ),
        .testTarget(
            name: "GMGdtAdapterTests",
            dependencies: ["GMGdtAdapter"]
        )
    ]
)
