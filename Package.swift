// swift-tools-version: 6.0
// The attodo sync engine for Swift. Generated from swift/Package.swift in
// todos.at at v0.3.0 (https://github.com/orta/todos.at/blob/v0.3.0/swift): change it there.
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
            url: "https://github.com/orta/todos.at/releases/download/v0.3.0/Attodo.xcframework.zip",
            checksum: "2d2a35c7c8ebd0725acac435b41e646637aaca6f96244a1bf599102c5ec0012b"
        ),
        .target(name: "Attodo", dependencies: ["CAttodo"]),
        .target(name: "AttodoAtproto", dependencies: ["Attodo"]),
        .testTarget(name: "AttodoTests", dependencies: ["Attodo"]),
        .testTarget(name: "AttodoAtprotoTests", dependencies: ["AttodoAtproto"], resources: [.copy("Vectors")]),
    ]
)
