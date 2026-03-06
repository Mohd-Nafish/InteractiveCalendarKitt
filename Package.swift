// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "InteractiveCalendarKit",

    platforms: [
        .iOS(.v16)   // <<< IMPORTANT
    ],

    products: [
        .library(
            name: "InteractiveCalendarKit",
            targets: ["InteractiveCalendarKit"]
        ),
    ],

    targets: [
        .target(
            name: "InteractiveCalendarKit"
        ),
        .testTarget(
            name: "InteractiveCalendarKitTests",
            dependencies: ["InteractiveCalendarKit"]
        ),
    ]
)
