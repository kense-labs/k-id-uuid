# k-id-uuid

K0181 · 通用唯一标识 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

解析规范 UUID 文本并输出小写，支持固定 16 字节与操作系统随机源生成 v4。输入不足或熵源失败保留输出。

## 使用与验证

在消费项目运行 `k add kense-labs/k-id-uuid` 和 `k lock`，然后在源码中使用 `import id_uuid;`。

[实现](id_uuid.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

108 个文本位置与字符组合，追加 256 种字节序列逐位核对 v4 版本、变体、负载和输入不变，另有 0 至 32 字节与两种来源状态的 66 项。端到端调用系统随机源，不证明随机性、唯一性或操作系统实现。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
