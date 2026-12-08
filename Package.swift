// swift-tools-version: 6.0
// The attodo sync engine for Swift. Generated from swift/Package.swift in
// todos.at at v0.4.0 (https://github.com/orta/todos.at/blob/v0.4.0/swift): change it there.
import PackageDescription

let package = Package(
    name: "Attodo",
    platforms: [.macOS(.v14), .iOS(.v17)],
    products: [
        .library(name: "Attodo", targets: ["Attodo"]),
        .library(name: "AttodoAtproto", targets: ["AttodoAtproto"]),
    ],
    targets: [
        .binaryTarget(
            name: "CAttodo",
            url: "https://github.com/orta/todos.at/releases/download/v0.4.0/Attodo.xcframework.zip",
            checksum: "f941c6da1ffe05060c2b40be9790f6c31f8c1ba141ad21513cf300cba1d7c1bf"
        ),
        .target(name: "Attodo", dependencies: ["CAttodo"]),
        .target(name: "AttodoAtproto", dependencies: ["Attodo"]),
        .testTarget(name: "AttodoTests", dependencies: ["Attodo"]),
        .testTarget(name: "AttodoAtprotoTests", dependencies: ["AttodoAtproto"], resources: [.copy("Vectors")]),
    ]
)
