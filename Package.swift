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
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.0/PTKernel.xcframework.zip",
			checksum: "48bb209bf1e8486fe43a36ed4002d4be2051c544dd8f51b23df71f884099a44d"
		),
		.binaryTarget(
			name: "ProductTree",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.0/ProductTree.xcframework.zip",
			checksum: "78a43436f6abe77384414330fb7e1553f2ebd6a0e1c542bf2cbaf47c25d4d426"
		),
		.binaryTarget(
			name: "PTHealth",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.0/PTHealth.xcframework.zip",
			checksum: "dbf485605ccedffdb8322084ceb0bb6c31a6a51806eb7da7873ee915d1bda9d5"
		),
		.binaryTarget(
			name: "PTAnalytics",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.0/PTAnalytics.xcframework.zip",
			checksum: "1b0d4049eef3911d271cdc606b814074a612b1e0f62994ddb26a973d50eea951"
		),
		.binaryTarget(
			name: "PTFlags",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.0/PTFlags.xcframework.zip",
			checksum: "0e212a017ca8e8b2853bd37e503714c95e8e8c0e5473af6472de4db4c56b4e0c"
		),
		.binaryTarget(
			name: "ProductTreeCreators",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.0/ProductTreeCreators.xcframework.zip",
			checksum: "6ff839aa250189e44e88755cb8357996627bc51b8e06228a9e68eedb64bc8e35"
		),
		.binaryTarget(
			name: "ProductTreePurchases",
			url: "https://github.com/canter-sh/canter-ios/releases/download/0.11.0/ProductTreePurchases.xcframework.zip",
			checksum: "43848113ee8a28b0382bc048cabee831e599cabfd724da2721d0f1f8b3b812da"
		)
	]
)
