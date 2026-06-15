import Vapor

func routes(_ app: Application) throws {
	app.get(use: homeHandler)
	app.get("health", use: healthHandler)
	app.get("api", "hello", use: helloHandler)
	app.get("api", "echo", use: echoHandler)
}

func homeHandler(_ request: Request) async throws -> Response {
	let html = """
	<html>
		<head><title>Swift Vapor Demo</title></head>
		<body>
			<h1>Swift Vapor Demo</h1>
			<p>This demo is running with Vapor.</p>
			<ul>
				<li><a href="/health">GET /health</a></li>
				<li><a href="/api/hello?name=Swift">GET /api/hello?name=Swift</a></li>
				<li><a href="/api/echo?message=Hello">GET /api/echo?message=Hello</a></li>
			</ul>
		</body>
	</html>
	"""

	var headers = HTTPHeaders()
	headers.replaceOrAdd(name: .contentType, value: "text/html; charset=utf-8")
	return Response(status: .ok, headers: headers, body: .init(string: html))
}

func healthHandler(_ request: Request) async throws -> HealthResponse {
	request.logger.info("Sources/VaporServerDemo/routes.swift#healthHandler: health check requested")
	return HealthResponse(
		ok: true,
		framework: "Vapor",
		language: "Swift",
		time: Date()
	)
}

func helloHandler(_ request: Request) async throws -> HelloResponse {
	let name = request.query[String.self, at: "name"].nonEmpty ?? "World"
	request.logger.info("Sources/VaporServerDemo/routes.swift#helloHandler: greeting name=\(name)")
	return HelloResponse(message: "Hello, \(name)!", name: name)
}

func echoHandler(_ request: Request) async throws -> EchoResponse {
	let message = request.query[String.self, at: "message"] ?? ""
	request.logger.info("Sources/VaporServerDemo/routes.swift#echoHandler: echo length=\(message.count)")
	return EchoResponse(message: message, length: message.count)
}

struct HealthResponse: Content {
	let ok: Bool
	let framework: String
	let language: String
	let time: Date
}

struct HelloResponse: Content {
	let message: String
	let name: String
}

struct EchoResponse: Content {
	let message: String
	let length: Int
}

private extension Optional where Wrapped == String {
	var nonEmpty: String? {
		guard let value = self, !value.isEmpty else {
			return nil
		}
		return value
	}
}
