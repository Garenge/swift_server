# PerfectServerDemo [简体中文](README.zh_CN.md)

A small Swift server-side practice project built with Perfect HTTP Server.

This demo is intentionally simple so it can be compared with the sibling
`VaporServerDemo` project.

## Requirements

- Swift Package Manager
- macOS or Linux

## Run

```bash
swift run PerfectServerDemo
```

The server listens on [http://localhost:8181](http://localhost:8181).

## Routes

- `GET /` - HTML index page with demo links.
- `GET /health` - JSON health check.
- `GET /api/hello?name=Swift` - JSON greeting.
- `GET /api/echo?message=Hello` - JSON echo response.

## Build

```bash
swift build
```

## Notes

Perfect is an older Swift server-side framework. It is useful for seeing how
early Swift HTTP servers were structured. For a more modern comparison, see the
sibling Vapor demo project.

## Server-Side Swift Summary

Swift can be used outside Apple client apps to build HTTP APIs, JSON services,
health checks, HTML responses, and other backend workloads. The main value of
these demos is to show that Swift Package Manager can produce a runnable server
binary in the same way it produces command-line tools and libraries.

This Perfect demo uses a direct, early server-side Swift style:

- `PerfectHTTPServer` starts an HTTP server on port `8181`.
- `Routes` maps URL paths to handler functions.
- Handler functions read query parameters from `HTTPRequest`.
- Responses are written through `HTTPResponse`.
- JSON is encoded manually with `JSONSerialization`.

This style is easy to inspect because everything lives close to `main.swift`.
The tradeoff is that more framework behavior and response shaping must be wired
by hand compared with newer Swift server frameworks.
