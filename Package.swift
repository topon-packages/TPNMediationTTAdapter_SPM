// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TPNMediationTTAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "TPNMediationTTAdapter",
            targets: ["TPNMediationTTAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM.git", from: "6.5.60"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "8.0.2")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkTTAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkTTAdapter/80002.2.0/AnyThinkTTAdapter-80002.2.0.zip",
            checksum: "3a670c37d4bfd9b80f64af8b86a08403044fabcbde6ebe3c91059763aee45829"
        ),
        .target(
            name: "TPNMediationTTAdapterTarget",
            dependencies: [
                "AnyThinkTTAdapter",
                .product(name: "TPNiOS", package: "TPNiOS_SPM"),
                .product(name: "BUAdSDK", package: "Ads-CN")
            ],
            path: "Sources/TPNMediationTTAdapterTarget"
        )
    ]
)
