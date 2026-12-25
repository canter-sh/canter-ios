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
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.1/PTKernel.xcframework.zip",
			checksum: "261be37132887bb963e8e14c3390e8ab7894f9e7ef071aa1f71abfd01488b489"
		),
		.binaryTarget(
			name: "ProductTree",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.1/ProductTree.xcframework.zip",
			checksum: "316e00b4c06ebca2b124f64a672c80874a7cc8e07eddddd1130d648d24b7327b"
		),
		.binaryTarget(
			name: "PTHealth",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.1/PTHealth.xcframework.zip",
			checksum: "049722a3542e831fd31f2608f370400af7e0a1d601102d14a3a0359ce4642690"
		),
		.binaryTarget(
			name: "PTAnalytics",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.1/PTAnalytics.xcframework.zip",
			checksum: "82e2e6da1fc1868599a4cbc1c999b2d3d43e886ec4eb20f2212fcacbbbc6d07e"
		),
		.binaryTarget(
			name: "PTFlags",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.1/PTFlags.xcframework.zip",
			checksum: "e359cbb1d6dfc2792fef970c36d9fb29fb6545b27f7c5e04c4aa2bac323a7bcb"
		),
		.binaryTarget(
			name: "ProductTreeCreators",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.1/ProductTreeCreators.xcframework.zip",
			checksum: "b878d7aa855d8e3445110e277a0e48009555859a87e5a281e4bed3a764bd4ec0"
		),
		.binaryTarget(
			name: "ProductTreePurchases",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.1/ProductTreePurchases.xcframework.zip",
			checksum: "0dfcc958f0a74d3b602902bb5e1d6c59ad83339bff9c6e216a9d950edca569d7"
		)
	]
)
