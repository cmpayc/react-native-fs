// swift-tools-version: 6.0
import PackageDescription

// Swift Package Manager support for React Native's SwiftPM autolinking
// (react-native >= 0.87). CocoaPods users are unaffected; see RNFS.podspec.
//
// This package can't be built standalone: the two React Native packages are
// generated in the app, and their paths are relative to the symlink that
// autolinking creates at <app>/ios/build/generated/autolinking/libs/RNFS.
let package = Package(
    name: "RNFS",
    platforms: [.iOS("15.1")],
    products: [
        .library(name: "RNFS", targets: ["RNFS"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
    ],
    targets: [
        .target(
            name: "RNFS",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
            ],
            path: ".",
            // IntegrationTests must stay excluded: SwiftPM would otherwise treat its
            // asset catalog and Base.lproj as resources of this target.
            exclude: ["IntegrationTests", "RNFS.xcodeproj", "android", "windows"],
            sources: [
                "Downloader.m",
                "NSArray+Map.m",
                "RNFSManager.m",
                "Uploader.m",
            ],
            publicHeadersPath: "include",
            cSettings: [.headerSearchPath(".")],
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("MobileCoreServices"),
                .linkedFramework("Photos"),
                .linkedFramework("UIKit"),
            ]
        ),
    ]
)
