# VaporServerDemo [简体中文](README.zh_CN.md)

A small Swift server-side practice project built with Vapor.

This project mirrors the sibling `PerfectServerDemo` routes so the two
frameworks are easy to compare. The Vapor app is split into reusable
configuration and route files so the same app can be run from the command line
and exercised by tests.

## Requirements

- Swift Package Manager
- macOS or Linux

## Run

```bash
swift run VaporServerDemo
```

The server listens on [http://localhost:8080](http://localhost:8080).

## Routes

- `GET /` - HTML index page with demo links.
- `GET /health` - JSON health check.
- `GET /api/hello?name=Swift` - JSON greeting.
- `GET /api/echo?message=Hello` - JSON echo response.

## Build

```bash
swift build
```

## Test

```bash
swift test
```

The test suite uses `XCTVapor` to exercise the app in memory and covers:

- `GET /`
- `GET /health`
- `GET /api/hello?name=Swift`
- `GET /api/hello?name=`
- `GET /api/echo?message=Hello`

`Package.resolved` is checked in to keep the demo reproducible. In particular,
`async-http-client` is resolved to `1.24.0`, which matches Vapor's allowed
range while avoiding newer transitive dependencies that are not needed for this
demo.

## Compare With Perfect

Vapor is the more common modern Swift server-side framework. It uses SwiftNIO
under the hood and has first-class routing, Codable response handling, and async
entry points.

## Server-Side Swift Summary

Swift can be used as a backend language for small APIs, internal services,
command-backed web tools, and larger HTTP applications. Vapor is the more modern
example in this repository because it builds on SwiftNIO and embraces async
Swift, `Codable`, structured routing, middleware-friendly application setup, and
testable app configuration.

This Vapor demo uses the common modern pattern:

- `Sources/Run/main.swift` is only responsible for bootstrapping the process.
- `configure(_:)` centralizes server configuration such as host and port.
- `routes(_:)` maps paths to async request handlers.
- Response types conform to `Content`, so Vapor handles JSON encoding.
- Tests use `XCTVapor` to exercise routes without starting a real server.

Compared with the Perfect demo, this version is closer to how a production
Swift backend would usually be organized: route definitions, configuration, app
startup, and tests are separated so the project can grow without putting all
logic in one executable file.
