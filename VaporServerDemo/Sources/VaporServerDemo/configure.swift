import Vapor

public func configure(_ app: Application) throws {
	app.http.server.configuration.hostname = "127.0.0.1"
	app.http.server.configuration.port = 8080

	try routes(app)
}
