# Swift Server Demos

这个仓库包含两个 Swift 服务端 demo，用来对照学习 Swift 在后端开发中的两种
写法：

- `PerfectServerDemo`：使用 Perfect HTTP Server，展示较早期、较直接的
  Swift HTTP 服务组织方式。
- `VaporServerDemo`：使用 Vapor，展示更现代的 Swift 服务端项目结构。

两个 demo 提供相同的基础路由，方便比较框架差异：

- `GET /` - HTML 首页。
- `GET /health` - JSON 健康检查。
- `GET /api/hello?name=Swift` - JSON 问候。
- `GET /api/echo?message=Hello` - JSON 回显。

## 运行方式

运行 Perfect demo：

```bash
cd PerfectServerDemo
swift run PerfectServerDemo
```

服务地址：[http://localhost:8181](http://localhost:8181)

运行 Vapor demo：

```bash
cd VaporServerDemo
swift run VaporServerDemo
```

服务地址：[http://localhost:8080](http://localhost:8080)

## 关系和差异

这两个项目不是为了做性能结论，而是为了用最小接口展示 Swift 开发服务端的
可能性。它们都通过 Swift Package Manager 构建可执行服务，都能处理 HTTP
请求、读取 query 参数并返回 JSON。

主要差异在框架风格：

- Perfect 示例更集中，路由、handler、JSON 编码和服务启动都靠近 `main.swift`，
  适合理解早期 Swift 服务端如何直接启动一个 HTTP 服务。
- Vapor 示例更工程化，启动、配置、路由和测试分开组织，并使用 async handler、
  `Content`/`Codable` 响应模型和 `XCTVapor` 测试能力。

简单来说，Perfect 更适合作为历史和底层结构对照，Vapor 更适合作为现代
Swift 服务端开发的入门参考。
