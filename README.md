# k-rpc-sse

K 语言的服务器事件流库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

逐事件解析 SSE 的 data、event 和 id，支持 LF、CRLF、注释与多行拼接。仅消费完整事件，未实现自动重连。

## 使用

```k
import rpc_sse from "kense-labs/k-rpc-sse@main";
```

[实际接口](rpc_sse.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 到 15 字节完整事件及未结束样本，8 种预算。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
