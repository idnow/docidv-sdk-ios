// swift-tools-version:5.9
import PackageDescription

// Every framework embedded in all the products (all the modules except eID and DocIDVNfcModule).
let docIDVDependencies: [Target.Dependency] = [
    // Local DocIDV sdk binaries
    "DocIDVCommon",
    "DocIDV",
    "DocIDVUnisseyModule",
    "DocIDVCameraModule",
    "DocIDVReadIDModule",
    "DocIDVFaceTecModule",
    "DocIDVDocumentVisionModule",
    // External frameworks saved locally
    "opencv2",
    "TensorFlowLiteTaskVisionC",
    "ReadID_UI",
    "FaceTecSDK",
    // External public frameworks
    .product(name: "SunflowerSwiftUI", package: "sunflower-sdk-ios"),
    .product(name: "SunflowerUIKit", package: "sunflower-sdk-ios"),
    .product(name: "UnisseySdk", package: "sdk-ios")
]

let package = Package(
    name: "DocIDV",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "DocIDV",
            targets: ["DocIDV-Target-Wrapper"]
        ),
        .library(
            name: "EID-Governikus",
            targets: ["EID-Governikus-Target-Wrapper"]
        ),
        .library(
            name: "NFC",
            targets: ["NFC-Target-Wrapper"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/idnow/eid-sdk-ios.git", exact: "1.6.1"),
        .package(url: "https://github.com/unissey/sdk-ios.git", exact: "5.0.0"),
        .package(url: "https://github.com/idnow/sunflower-sdk-ios.git", exact: "2.3.1"),
        .package(url: "https://github.com/idnow/nfc-reader-ux-sdk-ios.git", exact: "1.5.1")
    ],
    targets: [
        .binaryTarget(
            name: "DocIDVCommon",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDVCommon.xcframework.zip",
            checksum: "6d9820dc4d73df5d87477a3d3107537457835bb5dc33fa8d3e0e9ab4e4823c5c"
        ),
        .binaryTarget(
            name: "DocIDV",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDV.xcframework.zip",
            checksum: "1d7d8ef86a41fd07f761049f50482b963a9d8af0b3835818126851af4723b67e"
        ),
        .binaryTarget(
            name: "DocIDVUnisseyModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDVUnisseyModule.xcframework.zip",
            checksum: "4a3141b20d208ab31101ba79dfb2696a84f50a3f03851808b8169ba2bdc4ba9a"
        ),
        .binaryTarget(
            name: "DocIDVCameraModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDVCameraModule.xcframework.zip",
            checksum: "661622f2957c8998c337aa7632671bd12df46715882ae9322f0300771be3e852"
        ),
        .binaryTarget(
            name: "DocIDVNfcModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDVNfcModule.xcframework.zip",
            checksum: "fee3f897b2713ede03c091f9284d33b74f238cf0a95f2b6d9956e24ce7e1f402"
        ),
        .binaryTarget(
            name: "DocIDVReadIDModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDVReadIDModule.xcframework.zip",
            checksum: "6349d1f47f679ae9ec1f394bd50b09f1669684c74e8bfcb4206d9173eb02fa2d"
        ),
        .binaryTarget(
            name: "DocIDVFaceTecModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDVFaceTecModule.xcframework.zip",
            checksum: "1d9efe2f263e0b5e2509c277d3bd86ba7422bb1b01ef4761feabff53a7e0f003"
        ),
        .binaryTarget(
            name: "DocIDVDocumentVisionModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDVDocumentVisionModule.xcframework.zip",
            checksum: "d892ceec308f5b8350610039087784a155ccd312f908d9e2a527305b26f34f35"
        ),
        .binaryTarget(
            name: "DocIDVEIDGovernikusModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDVEIDGovernikusModule.xcframework.zip",
            checksum: "3355b5ea1b36067afa04d1b14b49004270ad8c062e3927717843409b0d60b38d"
        ),
        .binaryTarget(
            name: "DocIDVUIKitModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.21.0/DocIDVUIKitModule.xcframework.zip",
            checksum: "420f64cf374f78a272fb028c6ed809b82891dd8ac8676568344effcb5979beb7"
        ),
        .binaryTarget(
            name: "opencv2",
            path: "Frameworks/opencv2.xcframework"
        ),
        .binaryTarget(
            name: "TensorFlowLiteTaskVisionC",
            path: "Frameworks/TensorFlowLiteTaskVisionC.xcframework"
        ),
        .binaryTarget(
            name: "ReadID_UI",
            path: "Frameworks/ReadID_UI.xcframework"
        ),
        .binaryTarget(
            name: "FaceTecSDK",
            path: "Frameworks/FaceTecSDK.xcframework"
        ),
        .target(
            name: "DocIDV-Target-Wrapper",
            dependencies: docIDVDependencies,
            path: "sources"
        ),
        .target(
            name: "EID-Governikus-Target-Wrapper",
            dependencies: docIDVDependencies + [
                // Local DocIDV sdk binaries
                "DocIDVEIDGovernikusModule",
                "DocIDVUIKitModule",
                // External public frameworks
                .product(name: "IDnowEIDGovernikus", package: "eid-sdk-ios")
            ],
            path: "sources-eid-governikus"
        ),
        .target(
            name: "NFC-Target-Wrapper",
            dependencies: docIDVDependencies + [
                // Local DocIDV sdk binaries
                "DocIDVNfcModule",
                "DocIDVUIKitModule",
                // External public frameworks
                .product(name: "NFCReaderUXLibrary", package: "nfc-reader-ux-sdk-ios")
            ],
            path: "sources-nfc"
        )
    ]
)
