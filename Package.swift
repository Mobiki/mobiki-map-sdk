// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MobikiSDK",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "MobikiSDK", targets: ["MobikiSDK"])
    ],
    targets: [
        .binaryTarget(
            name: "MobikiSDK",
            url: "https://github.com/Mobiki/mobiki-map-sdk/releases/download/v1.1.0/MobikiSDK.xcframework.zip",
            checksum: "0a50bfc621c85976dfe2d9cb13daff27fe663bdfa4139a0ed0368691bb41ed47"
        )
    ]
)
