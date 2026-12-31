// swift-tools-version:6.0
import Foundation
import PackageDescription

// PAG binary configuration: release
let localConfiguration = URL(fileURLWithPath: #filePath).deletingLastPathComponent().appendingPathComponent(".pag-binary-package-path")
let configuredPath = try? String(contentsOf: localConfiguration, encoding: .utf8).trimmingCharacters(in: .whitespacesAndNewlines)
let binaryPackage = configuredPath
let binaryDependency: Package.Dependency
if let binaryPackage {
    binaryDependency = .package(name: "libpag-xcframework", path: binaryPackage)
} else {
    binaryDependency = .package(url: "https://github.com/HaishinKit/libpag-xcframework.git", exact: "4.5.106")
}
let package = Package(
    name: "PAGScreenObjects",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [.library(name: "PAGScreenObjects", targets: ["PAGScreenObjects"])],
    dependencies: [
        .package(url: "https://github.com/HaishinKit/HaishinKit.swift.git", from: "2.3.3"),
        .package(url: "https://github.com/swiftlang/swift-docc-plugin", from: "1.4.5"),
        binaryDependency
    ],
    targets: [
        .testTarget(name: "PAGScreenObjectsTests", dependencies: ["PAGScreenObjects", .product(name: "libpag", package: "libpag-xcframework")], path: "Tests"),
        .executableTarget(name: "PAGProbe", dependencies: ["PAGScreenObjects"], path: "Probe"),
        .target(name: "PAGScreenObjects", dependencies: [
            .product(name: "HaishinKit", package: "HaishinKit.swift"),
            .product(name: "libpag", package: "libpag-xcframework")
        ], path: "Sources")
    ]
)
