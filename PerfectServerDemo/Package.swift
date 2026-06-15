// swift-tools-version:4.2

import PackageDescription

let package = Package(
	name: "PerfectServerDemo",
	products: [
		.executable(name: "PerfectServerDemo", targets: ["PerfectServerDemo"])
	],
	dependencies: [
		.package(url: "https://github.com/PerfectlySoft/Perfect-HTTPServer.git", from: "3.0.23"),
	],
	targets: [
		.target(name: "PerfectServerDemo", dependencies: ["PerfectHTTPServer"])
	]
)
