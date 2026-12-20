# k-rpc-sse

K0462 · 服务器事件流 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

逐事件解析 SSE 的 data、event 和 id，支持 LF、CRLF、注释与多行拼接。仅消费完整事件，未实现自动重连。

## 架构与安装

公开接口与实现位于 [`rpc_sse.k`](rpc_sse.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import rpc_sse;`：

```sh
k add kense-labs/k-rpc-sse --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](rpc_sse.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：0 到 15 字节完整事件及未结束样本，8 种预算。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
