# k-id-uuid

K 语言的通用唯一标识库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

解析大小写 UUID 规范文本并输出小写，支持从 16 字节生成 v4 位布局。调用方提供随机源。

## 使用

```k
import id_uuid from "kense-labs/k-id-uuid@main";
```

[实际接口](id_uuid.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为对每个文本位置替换为十六进制、连字符或非法字符。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
