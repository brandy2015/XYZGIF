// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "XYZGIF",
    platforms: [.iOS(.v18)],
    products: [.library(name: "XYZGIF", targets: ["XYZGIF"])],
    dependencies: [
        .package(url: "https://github.com/kirualex/SwiftyGif.git", "5.4.0"..<"5.5.0"),
        .package(url: "https://github.com/brandy2015/XYZPathKit.git", branch: "spm-ios18"),
        .package(url: "https://github.com/brandy2015/XYZTimeKit.git", branch: "spm-ios18"),
    ],
    targets: [.target(
        name: "XYZGIF",
        dependencies: [
            .product(name: "SwiftyGif", package: "SwiftyGif"),
            .product(name: "XYZPathKit", package: "XYZPathKit"),
            .product(name: "XYZTimeKit", package: "XYZTimeKit"),
        ],
        path: "XYZGIF/Source"
    ), .testTarget(name: "XYZGIFTests", dependencies: ["XYZGIF"])],
    swiftLanguageModes: [.v6]
)
