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
        .package(url: "https://github.com/bidmachine/BidMachinePlus-SPM.git", exact: "0.2.1"),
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
            url: "https://appodeal-ios.s3.us-west-1.amazonaws.com/Appodeal/SPM/AppodealBidMachinePlusAdapter/0.2.1.0/5b4817030bef/AppodealBidMachinePlusAdapter.xcframework.zip",
            checksum: "5b4817030befdccdf89d395457c44b93bab18a0907821cc6cef81985e639586a"
        ),

    ]
)
