// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "pdfium_flutter",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
    ],
    products: [
        .library(
            name: "pdfium-flutter",
            targets: ["pdfium_flutter"]
        ),
    ],
    targets: [
        .target(
            name: "pdfium_flutter",
            dependencies: [
                .target(name: "PDFium"),
            ],
            path: "Sources/main"
        ),
        .binaryTarget(
            name: "PDFium",
            url: "https://github.com/Telosnex/pdfrx/releases/download/pdfium-xcframework-chromium-8206/PDFium-chromium-8206-20261210-155120.xcframework.zip",
            checksum: "5364470d4be0ffa55dd9f7453046fba0f4e658d849ce4def49d9b94caa392213"
        ),
    ]
)
