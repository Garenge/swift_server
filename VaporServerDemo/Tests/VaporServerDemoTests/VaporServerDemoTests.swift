import XCTest
import XCTVapor
@testable import VaporServerDemo

final class VaporServerDemoTests: XCTestCase {
	func testHomeRouteReturnsHTMLIndex() async throws {
		try await withApp { app in
			try await app.test(.GET, "/") { response async in
				XCTAssertEqual(response.status, .ok)
				XCTAssertTrue(response.body.string.contains("Swift Vapor Demo"))
			}
		}
	}

	func testHealthRouteReturnsFrameworkMetadata() async throws {
		try await withApp { app in
			try await app.test(.GET, "/health") { response async in
				XCTAssertEqual(response.status, .ok)
				XCTAssertContains(response.body.string, #""ok":true"#)
				XCTAssertContains(response.body.string, #""framework":"Vapor""#)
				XCTAssertContains(response.body.string, #""language":"Swift""#)
			}
		}
	}

	func testHelloRouteUsesProvidedName() async throws {
		try await withApp { app in
			try await app.test(.GET, "/api/hello?name=Swift") { response async in
				XCTAssertEqual(response.status, .ok)
				XCTAssertContains(response.body.string, #""name":"Swift""#)
				XCTAssertContains(response.body.string, #""message":"Hello, Swift!""#)
			}
		}
	}

	func testHelloRouteFallsBackToWorld() async throws {
		try await withApp { app in
			try await app.test(.GET, "/api/hello?name=") { response async in
				XCTAssertEqual(response.status, .ok)
				XCTAssertContains(response.body.string, #""name":"World""#)
				XCTAssertContains(response.body.string, #""message":"Hello, World!""#)
			}
		}
	}

	func testEchoRouteReturnsMessageAndCharacterCount() async throws {
		try await withApp { app in
			try await app.test(.GET, "/api/echo?message=Hello") { response async in
				XCTAssertEqual(response.status, .ok)
				XCTAssertContains(response.body.string, #""message":"Hello""#)
				XCTAssertContains(response.body.string, #""length":5"#)
			}
		}
	}
}

private func withApp(_ test: (Application) async throws -> Void) async throws {
	let app = try await Application.make(.testing)

	do {
		try configure(app)
		try await test(app)
		try await app.asyncShutdown()
	} catch {
		try await app.asyncShutdown()
		throw error
	}
}

private func XCTAssertContains(
	_ string: String,
	_ substring: String,
	file: StaticString = #filePath,
	line: UInt = #line
) {
	XCTAssertTrue(string.contains(substring), "\(string) does not contain \(substring)", file: file, line: line)
}
