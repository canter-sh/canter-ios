// swift-tools-version: 5.9
// Canter for iOS (the ProductTree package): binary distribution. Built with Xcode 27.0 (Swift 6.4); open with Xcode 27 or later.
import PackageDescription

let package = Package(
	name: "ProductTree",
	platforms: [.iOS(.v16)],
	products: [
		.library(name: "ProductTree", targets: ["PTKernel", "ProductTree"]),
		.library(name: "ProductTreeExtension", targets: ["PTKernel"]),
		.library(name: "ProductTreeHealth", targets: ["PTKernel", "PTHealth"]),
		.library(name: "ProductTreeAnalytics", targets: ["PTKernel", "PTAnalytics"]),
		.library(name: "ProductTreeFlags", targets: ["PTKernel", "PTFlags"]),
		.library(name: "ProductTreeCreators", targets: ["PTKernel", "ProductTree", "ProductTreeCreators"]),
		.library(name: "ProductTreePurchases", targets: ["PTKernel", "ProductTreePurchases"])
	],
	targets: [
		.binaryTarget(
			name: "PTKernel",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.10.0/PTKernel.xcframework.zip",
			checksum: "32e5a92351d8495cf9d013987c8b844d1b89de8d3a36428ba931a8c527ce0330"
		),
		.binaryTarget(
			name: "ProductTree",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.10.0/ProductTree.xcframework.zip",
			checksum: "d27bc241756c0d46c966f10f775051844c82b3cc2b2629ea26fc1c7387db4567"
		),
		.binaryTarget(
			name: "PTHealth",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.10.0/PTHealth.xcframework.zip",
			checksum: "19b41f26e42566d3357db309cda9c8221268574a07e40f2e83c20d3bd0bf9508"
		),
		.binaryTarget(
			name: "PTAnalytics",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.10.0/PTAnalytics.xcframework.zip",
			checksum: "27df2122c77cc596d7b949cb8e55e5316d4b4fb46e6cf01c503f811254b4714b"
		),
		.binaryTarget(
			name: "PTFlags",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.10.0/PTFlags.xcframework.zip",
			checksum: "39fd894179233e9b09700c31b7e8571b9999dc8da5edfb4be2eeaa2c3a9bbce0"
		),
		.binaryTarget(
			name: "ProductTreeCreators",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.10.0/ProductTreeCreators.xcframework.zip",
			checksum: "a893a951c80f48ddfd331b4e69a4f1a0945e70026ab246f9611b5ca97a0b0c43"
		),
		.binaryTarget(
			name: "ProductTreePurchases",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.10.0/ProductTreePurchases.xcframework.zip",
			checksum: "e2a159a1cc987d0816a683b98faefa21b9792fc66eaaf44d79016c47c182984b"
		)
	]
)
