// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "LevelPlay-Verve-Adapter-Swift-Package",
  platforms: [.iOS(.v12)],
  products: [
    .library(name: "VerveAdapter", targets: ["VerveAdapter"]),
  ],
  dependencies: [
    .package(url: "https://github.com/vervegroup/hybid-ios-spm-sdk", exact: "3.10.0"),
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
      url: "https://raw.githubusercontent.com/ironsource-mobile/iOS-adapters/master/verve-adapter/5.8.0/ISVerveAdapter5.8.0.zip",
      checksum: "fa3eb7dcf445b154967fce3921c4b9112238b8a5e4c835f881b2ce0013e1f0cc"
    )
  ]
)
