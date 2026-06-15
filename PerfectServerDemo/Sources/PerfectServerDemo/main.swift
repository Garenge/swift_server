//
//  main.swift
//  PerfectServerDemo
//
//  Created by Kyle Jessup on 2015-11-05.
//	Copyright (C) 2015 PerfectlySoft, Inc.
//
//===----------------------------------------------------------------------===//
//
// This source file is part of the Perfect.org open source project
//
// Copyright (c) 2015 - 2016 PerfectlySoft Inc. and the Perfect project authors
// Licensed under Apache License v2.0
//
// See http://perfect.org/licensing.html for license information
//
//===----------------------------------------------------------------------===//
//

import PerfectHTTP
import PerfectHTTPServer
import Foundation

let serverPort = 8181

func homeHandler(request: HTTPRequest, response: HTTPResponse) {
	let html = """
	<html>
		<head><title>Swift Server Demo</title></head>
		<body>
			<h1>Swift Server Demo</h1>
			<p>This demo is running with Perfect HTTP Server.</p>
			<ul>
				<li><a href="/health">GET /health</a></li>
				<li><a href="/api/hello?name=Swift">GET /api/hello?name=Swift</a></li>
				<li><a href="/api/echo?message=Hello">GET /api/echo?message=Hello</a></li>
			</ul>
		</body>
	</html>
	"""
	response.setHeader(.contentType, value: "text/html")
	response.appendBody(string: html)
	response.completed()
}

func healthHandler(request: HTTPRequest, response: HTTPResponse) {
	sendJSON(response: response, body: [
		"ok": true,
		"framework": "Perfect HTTP Server",
		"language": "Swift",
		"time": currentTimestamp()
	])
}

func helloHandler(request: HTTPRequest, response: HTTPResponse) {
	let name = value(from: request, named: "name", defaultValue: "World")
	sendJSON(response: response, body: [
		"message": "Hello, \(name)!",
		"name": name
	])
}

func echoHandler(request: HTTPRequest, response: HTTPResponse) {
	let message = value(from: request, named: "message", defaultValue: "")
	sendJSON(response: response, body: [
		"message": message,
		"length": message.count
	])
}

func value(from request: HTTPRequest, named name: String, defaultValue: String) -> String {
	guard let value = request.param(name: name), !value.isEmpty else {
		return defaultValue
	}
	return value
}

func currentTimestamp() -> String {
	return ISO8601DateFormatter().string(from: Date())
}

func sendJSON(response: HTTPResponse, body: [String: Any]) {
	do {
		let data = try JSONSerialization.data(withJSONObject: body, options: [.prettyPrinted])
		let json = String(data: data, encoding: .utf8) ?? "{}"
		response.setHeader(.contentType, value: "application/json")
		response.appendBody(string: json)
		response.completed()
	} catch {
		response.status = .internalServerError
		response.setHeader(.contentType, value: "application/json")
		response.appendBody(string: #"{"error":"failed to encode response"}"#)
		response.completed()
	}
}

// Configure one server which:
//	* Serves a small Swift server demo at <host>:<port>/
//	* Serves static files out of the "./webroot"
//		directory (which must be located in the current working directory).
//	* Performs content compression on outgoing data when appropriate.
var routes = Routes()
routes.add(method: .get, uri: "/", handler: homeHandler)
routes.add(method: .get, uri: "/health", handler: healthHandler)
routes.add(method: .get, uri: "/api/hello", handler: helloHandler)
routes.add(method: .get, uri: "/api/echo", handler: echoHandler)
routes.add(method: .get, uri: "/**",
		   handler: StaticFileHandler(documentRoot: "./webroot", allowResponseFilters: true).handleRequest)
try HTTPServer.launch(name: "localhost",
					  port: serverPort,
					  routes: routes,
					  responseFilters: [
						(PerfectHTTPServer.HTTPFilter.contentCompression(data: [:]), HTTPFilterPriority.high)])
