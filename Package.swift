// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "KeyboardDoneKit",
    platforms: [
        // `ToolbarItemPlacement.keyboard` in SwiftUI needs iOS 15
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "KeyboardDoneKit",
            targets: ["KeyboardDoneKit"]
        ),
    ],
    targets: [
        .target(
            name: "KeyboardDoneKit"
        ),
    ]
)
