# 通用唯一标识接口草案

建议导入名为 `id_uuid`。以下为讨论用伪签名，未承诺 K ABI。

```text
parse_uuid(input, options) -> Result
uuid_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为通用唯一标识构造最小有效标识参数与数据源，调用 parse_uuid。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

## 当前 v4 接口

new_v4(out) 从 K 标准库 os.random_bytes 读取 16 字节。from_entropy(source, ready, out) 用于调用方提供随机数据或重放固定夹具。ready 必须为真且长度恰好 16，成功时替换为 36 字节小写文本，失败不改变输出。固定输入不具备随机性。原有 render 接口仍追加到输出。
