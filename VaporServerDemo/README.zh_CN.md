# VaporServerDemo [English](README.md)

一个使用 Vapor 编写的 Swift 服务端练习项目。

这个项目和并列的 `PerfectServerDemo` 提供相同路由，方便对照两个框架的写法。
Vapor 版本已经拆分出可复用的配置和路由文件，因此同一份 app 既可以命令行启动，
也可以在测试里直接加载。

## 环境要求

- Swift Package Manager
- macOS 或 Linux

## 运行

```bash
swift run VaporServerDemo
```

服务会监听 [http://localhost:8080](http://localhost:8080)。

## 路由

- `GET /` - 带 demo 链接的 HTML 首页。
- `GET /health` - JSON 健康检查。
- `GET /api/hello?name=Swift` - JSON 问候。
- `GET /api/echo?message=Hello` - JSON 回显。

## 构建

```bash
swift build
```

## 测试

```bash
swift test
```

测试使用 `XCTVapor` 在内存中访问 app，覆盖：

- `GET /`
- `GET /health`
- `GET /api/hello?name=Swift`
- `GET /api/hello?name=`
- `GET /api/echo?message=Hello`

项目提交 `Package.resolved` 用来固定可复现的依赖组合。其中
`async-http-client` 固定到 `1.24.0`，这个版本仍在 Vapor 允许范围内，同时避免
demo 不需要的新传递依赖。

## 和 Perfect 对照

Vapor 是现在更常见的 Swift 服务端框架，底层使用 SwiftNIO，并提供路由、
Codable 响应处理和 async handler 等现代 Swift 写法。

## Swift 服务端总结

Swift 可以作为后端语言使用，适合编写小型 API、内部服务、命令行工具背后的
Web 管理接口，以及更完整的 HTTP 应用。Vapor 是这个仓库里更现代的示例：
它基于 SwiftNIO，支持 async Swift、`Codable`、结构化路由、可测试的 app
配置方式，也更接近真实项目的组织习惯。

这个 Vapor demo 展示了常见的现代 Swift 服务端写法：

- `Sources/Run/main.swift` 只负责启动进程。
- `configure(_:)` 集中配置服务地址、端口等应用设置。
- `routes(_:)` 把 URL 路径映射到 async handler。
- 响应结构体遵守 `Content`，由 Vapor 自动完成 JSON 编码。
- 测试使用 `XCTVapor`，不需要真正启动端口也能访问路由。

和 Perfect demo 相比，这个版本更适合观察 Swift 服务端项目如何逐步工程化：
启动、配置、路由和测试被拆开，后续扩展数据库、认证、中间件或更多接口时，
不会把所有逻辑都堆在一个可执行文件里。
