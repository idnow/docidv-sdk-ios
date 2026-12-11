// swift-tools-version:5.9
import PackageDescription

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
        .package(url: "https://github.com/idnow/eid-sdk-ios.git", exact: "1.6.0"),
        .package(url: "https://github.com/idnow/sunflower-sdk-ios.git", exact: "2.3.0"),
        .package(url: "https://github.com/idnow/nfc-reader-ux-sdk-ios.git", exact: "1.5.0"),
        .package(url: "https://github.com/unissey/sdk-ios.git", exact: "5.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "DocIDVCommon",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.20.0/DocIDVCommon.xcframework.zip",
            checksum: "95ab9cc97df2f24e6dbf341aad13600b3b06bd5249b52f930d740be42ad877d5"
        ),
        .binaryTarget(
            name: "DocIDV",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.20.0/DocIDV.xcframework.zip",
            checksum: "dfa0c1e6242692629cd46a39c959c9aeb0fe71741c5f9bbc9f2461543a583962"
        ),
        .binaryTarget(
            name: "DocIDVAIModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.20.0/DocIDVAIModule.xcframework.zip",
            checksum: "6f0ba6b80f4efab1f906aac0fe7ed8f6296a99b193eae5616550430da57d6757"
        ),
        .binaryTarget(
            name: "DocIDVAI",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.20.0/DocIDVAI.xcframework.zip",
            checksum: "8f66b416d5e885ded15164a5f32d0b8324ddbf9a83cc41fbe3b4fada331cd93e"
        ),
        .binaryTarget(
            name: "DocIDVEIDGovernikusModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.20.0/DocIDVEIDGovernikusModule.xcframework.zip",
            checksum: "9491c6dc0639defd57011f14de04c07f68a80b35b15de29ec186838bb439a576"
        ),
        .binaryTarget(
            name: "DocIDVNfcModule",
            url: "https://github.com/idnow/docidv-sdk-ios/releases/download/1.20.0/DocIDVNfcModule.xcframework.zip",
            checksum: "1e9a8013641d6d49e58ac06b594e78004293cd1dfd95b80a6d3b54771e4c880f"
        ),
        .binaryTarget(
            name: "FaceTecSDK",
            path: "Frameworks/FaceTecSDK.xcframework"
        ),
        .binaryTarget(
            name: "ReadID_UI",
            path: "Frameworks/ReadID_UI.xcframework"
        ),
        .binaryTarget(
            name: "opencv2",
            path: "Frameworks/opencv2.xcframework"
        ),
        .binaryTarget(
            name: "TensorFlowLiteTaskVisionC",
            path: "Frameworks/TensorFlowLiteTaskVisionC.xcframework"
        ),
        .target(
            name: "DocIDV-Target-Wrapper",
            dependencies: [
                // Local DocIDV sdk binaries
                "DocIDV",
                "DocIDVCommon",
                "DocIDVAIModule",
                "DocIDVAI",
                // External frameworks saved locally
                "FaceTecSDK",
                "ReadID_UI",
                "opencv2",
                "TensorFlowLiteTaskVisionC",
                // External public frameworks
                .product(name: "UnisseySdk", package: "sdk-ios"),
                .product(name: "SunflowerUIKit", package: "sunflower-sdk-ios")
            ],
            path: "sources"
        ),
        .target(
            name: "EID-Governikus-Target-Wrapper",
            dependencies: [
                // Local DocIDV sdk binaries
                "DocIDV",
                "DocIDVCommon",
                "DocIDVAIModule",
                "DocIDVAI",
                "DocIDVEIDGovernikusModule",
                // External frameworks saved locally
                "FaceTecSDK",
                "ReadID_UI",
                "opencv2",
                "TensorFlowLiteTaskVisionC",
                // External public frameworks
                .product(name: "UnisseySdk", package: "sdk-ios"),
                .product(name: "SunflowerUIKit", package: "sunflower-sdk-ios"),
                .product(name: "IDnowEIDGovernikus", package: "eid-sdk-ios")
            ],
            path: "sources-eid-governikus"
        ),
        .target(
            name: "NFC-Target-Wrapper",
            dependencies: [
                // Local DocIDV sdk binaries
                "DocIDV",
                "DocIDVCommon",
                "DocIDVAIModule",
                "DocIDVAI",
                "DocIDVNfcModule",
                // External frameworks saved locally
                "FaceTecSDK",
                "ReadID_UI",
                "opencv2",
                "TensorFlowLiteTaskVisionC",
                // External public frameworks
                .product(name: "UnisseySdk", package: "sdk-ios"),
                .product(name: "SunflowerUIKit", package: "sunflower-sdk-ios"),
                .product(name: "NFCReaderUXLibrary", package: "nfc-reader-ux-sdk-ios")
            ],
            path: "sources-nfc"
        )
    ]
)
