# PerfectServerDemo [English](README.md)

一个使用 Perfect HTTP Server 编写的 Swift 服务端练习项目。

这个 demo 故意保持简单，方便和并列的 `VaporServerDemo` 项目对照学习。

## 环境要求

- Swift Package Manager
- macOS 或 Linux

## 运行

```bash
swift run PerfectServerDemo
```

服务会监听 [http://localhost:8181](http://localhost:8181)。

## 路由

- `GET /` - 带 demo 链接的 HTML 首页。
- `GET /health` - JSON 健康检查。
- `GET /api/hello?name=Swift` - JSON 问候。
- `GET /api/echo?message=Hello` - JSON 回显。

## 构建

```bash
swift build
```

## 说明

Perfect 是较早期的 Swift 服务端框架，适合用来观察早期 Swift HTTP
服务的组织方式。想看更现代的写法，可以对照并列的 Vapor demo 项目。

## Swift 服务端总结

Swift 不只可以写 iOS、macOS 客户端，也可以通过 Swift Package Manager
构建可执行的服务端程序，用来提供 HTTP 接口、JSON API、健康检查、简单 HTML
页面等后端能力。

这个 Perfect demo 展示的是较早期、较直接的 Swift 服务端写法：

- 使用 `PerfectHTTPServer` 在 `8181` 端口启动 HTTP 服务。
- 使用 `Routes` 把 URL 路径映射到 handler 函数。
- 在 handler 中通过 `HTTPRequest` 读取 query 参数。
- 通过 `HTTPResponse` 手动设置响应头和响应体。
- 使用 `JSONSerialization` 手动编码 JSON。

这种写法的优点是结构直观，所有逻辑都集中在 `main.swift` 附近，适合看清楚
Swift 如何从零启动一个 HTTP 服务。取舍是：相比现代框架，路由组织、响应模型、
测试支持和工程化能力都更需要开发者自己维护。
