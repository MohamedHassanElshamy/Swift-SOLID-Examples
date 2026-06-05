// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftSOLIDExamples",
    platforms: [
        .macOS(.v12)
    ],
    products: [
        .executable(name: "SwiftSOLIDExamples", targets: ["SwiftSOLIDExamples"])
    ],
    targets: [
        .executableTarget(
            name: "SwiftSOLIDExamples",
            path: "Sources/SwiftSOLIDExamples"
        )
    ]
)
