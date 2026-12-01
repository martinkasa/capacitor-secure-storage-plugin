// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorSecureStoragePlugin",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorSecureStoragePlugin",
            targets: ["SecureStoragePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "SecureStoragePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/SecureStoragePlugin")
    ]
)