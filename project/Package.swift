// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "SUDGIWrapper",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "SUDGIWrapper", targets: ["SUDGIWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/SUD-GLOBAL/sud-gi-ios.git", exact: "3.0.0"),
        .package(url: "https://github.com/CoderMJLee/MJExtension.git", exact: "3.4.2")
    ],
    targets: [
        .target(
            name: "SUDGIWrapper",
            dependencies: [
                .product(name: "SUDGI", package: "sud-gi-ios"),
                .product(name: "MJExtension", package: "MJExtension")
            ],
            path: ".",
            exclude: [
                "Common", "Example", "README.md", "SUDSDK", "SudGameHelper", "Tests",
                "SUDCoreKit.podspec", "SUDGI.podspec", "SUDGIWrapper.podspec",
                "SUDReport.podspec", "SudASR.podspec", "SudMGP-test.podspec",
                "SUDGIWrapper/LICENSE"
            ],
            sources: ["SUDGIWrapper"],
            publicHeadersPath: "SPM/include",
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation")
            ]
        )
    ]
)
