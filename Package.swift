// swift-tools-version: 6.0
// The attodo sync engine for Swift. Generated from swift/Package.swift in
// todos.at at v0.2.0 (https://github.com/orta/todos.at/blob/v0.2.0/swift): change it there.
import PackageDescription

let package = Package(
    name: "Attodo",
    platforms: [.macOS(.v13), .iOS(.v16)],
    products: [
        .library(name: "Attodo", targets: ["Attodo"]),
    ],
    targets: [
        .binaryTarget(
            name: "CAttodo",
            url: "https://github.com/orta/todos.at/releases/download/v0.2.0/Attodo.xcframework.zip",
            checksum: "1e4bbcec83e173fe8d37d50c7cf77b89df71557130e91210d9e91aa140e77acf"
        ),
        .target(name: "Attodo", dependencies: ["CAttodo"]),
        .testTarget(name: "AttodoTests", dependencies: ["Attodo"]),
    ]
)
