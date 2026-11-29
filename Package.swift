// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "XcodeDevToolSDK",
    platforms: [
        .iOS(.v16),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "XcodeDevToolSDK",
            targets: ["XcodeDevToolSDK"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "XcodeDevToolSDK",
            url: "https://github.com/AKASHKUMAR507/XcodeDevTool-Releases/releases/download/v1.0.0/XcodeDevToolSDK.xcframework.zip",
            checksum: "7fb75a03b3e58390266567a3223de91a8418893f20e2b09ead3c167a8187cf26"
        )
    ]
)
