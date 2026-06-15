// swift-tools-version:5.9

import PackageDescription

let package = Package(
	name: "VaporServerDemo",
	platforms: [
		.macOS(.v13)
	],
	products: [
		.executable(name: "VaporServerDemo", targets: ["Run"])
	],
	dependencies: [
		.package(url: "https://github.com/vapor/vapor.git", from: "4.121.4"),
		.package(url: "https://github.com/swift-server/async-http-client.git", exact: "1.24.0")
	],
	targets: [
		.target(
			name: "VaporServerDemo",
			dependencies: [
				.product(name: "Vapor", package: "vapor")
			]
		),
		.executableTarget(
			name: "Run",
			dependencies: [
				.target(name: "VaporServerDemo")
			],
			path: "Sources/Run"
		),
		.testTarget(
			name: "VaporServerDemoTests",
			dependencies: [
				.target(name: "VaporServerDemo"),
				.product(name: "XCTVapor", package: "vapor")
			]
		)
	]
)
