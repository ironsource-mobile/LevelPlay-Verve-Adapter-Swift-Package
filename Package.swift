// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "LevelPlay-Verve-Adapter-Swift-Package",
  platforms: [.iOS(.v12)],
  products: [
    .library(name: "VerveAdapter", targets: ["VerveAdapter"]),
  ],
  dependencies: [
    .package(url: "https://github.com/vervegroup/hybid-ios-spm-sdk", exact: "3.10.1"),
    .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", "9.0.0"..<"10.0.0"),
  ],
  targets: [
    .target(
      name: "VerveAdapter",
      dependencies: [
        "VerveAdapterSDK",
        .product(name: "HyBid", package: "hybid-ios-spm-sdk"),
        .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
      ]
    ),
    .binaryTarget(
      name: "VerveAdapterSDK",
      url: "https://raw.githubusercontent.com/ironsource-mobile/iOS-adapters/master/verve-adapter/5.9.0/ISVerveAdapter5.9.0.zip",
      checksum: "ccf01f60d6e03fd21bf4fbe8d9d07f88f1df0a34a8d4e92c9cca7f4789b0f0d9"
    )
  ]
)
