// swift-tools-version:5.9
// Swift Package for the HiTechCloud Status Page SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudStatusPage",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudStatusPage", targets: ["HiTechCloudStatusPage"]),
    ],
    dependencies: [
        // CryptoKit on Apple platforms, swift-crypto (same API) on Linux
        .package(url: "https://github.com/apple/swift-crypto.git", "3.0.0"..<"5.0.0"),
    ],
    targets: [
        .target(
            name: "HiTechCloudStatusPage",
            dependencies: [.product(name: "Crypto", package: "swift-crypto", condition: .when(platforms: [.linux]))],
            path: "swift/Sources/HiTechCloudStatusPage"
        ),
        .testTarget(
            name: "HiTechCloudStatusPageTests",
            dependencies: ["HiTechCloudStatusPage"],
            path: "swift/Tests/HiTechCloudStatusPageTests"
        ),
        .executableTarget(
            name: "HiTechCloudStatusPageExample",
            dependencies: ["HiTechCloudStatusPage"],
            path: "swift/Examples/Basic"
        ),
    ]
)
