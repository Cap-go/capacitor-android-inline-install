// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorAndroidInlineInstall",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorAndroidInlineInstall",
            targets: ["AndroidInlineInstallPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "AndroidInlineInstallPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/AndroidInlineInstallPlugin"),
        .testTarget(
            name: "AndroidInlineInstallPluginTests",
            dependencies: ["AndroidInlineInstallPlugin"],
            path: "ios/Tests/AndroidInlineInstallPluginTests")
    ]
)
