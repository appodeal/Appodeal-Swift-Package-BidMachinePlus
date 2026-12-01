// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "AppodealBidMachinePlusAdapter",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "AppodealBidMachinePlusAdapter",
            targets: ["AppodealBidMachinePlusAdapterWrapper"]),
    ],
    dependencies: [
        .package(url: "https://github.com/appodeal/Appodeal-Swift-Package.git", "4.4.3"..<"5.0.0"),
        .package(url: "https://github.com/bidmachine/BidMachinePlus-SPM.git", exact: "0.2.0"),
    ],
    targets: [
        .target(
            name: "AppodealBidMachinePlusAdapterWrapper",
            dependencies: [
                .product(name: "AppodealSDK", package: "Appodeal-Swift-Package"),
                .product(name: "BidMachinePlus", package: "BidMachinePlus-SPM"),
                .target(name: "AppodealBidMachinePlusAdapter"),
            ],
            path: "Sources",
            sources: ["Exports.swift"]
        ),
        .binaryTarget(
            name: "AppodealBidMachinePlusAdapter",
            url: "https://appodeal-ios.s3.us-west-1.amazonaws.com/Appodeal/SPM/AppodealBidMachinePlusAdapter/0.2.0.12/ba60482592d8/AppodealBidMachinePlusAdapter.xcframework.zip",
            checksum: "ba60482592d8f489742fb1df8997516db2fb013b757031e11023b390c70bf00d"
        ),

    ]
)
