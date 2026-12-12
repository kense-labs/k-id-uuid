# 有限域契约验证

- 实现提交 `ac46a185689124f37b8d94f1ca099944315ba5c6`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为解析大小写 UUID 规范文本并输出小写，支持从 16 字节生成 v4 位布局。调用方提供随机源。
- [独立判据及枚举](model.k) 生成 108 个观察值，期望为真的有 36 个，为假的有 72 个。
- 输入边界为对每个文本位置替换为十六进制、连字符或非法字符。
- 契约文件 SHA-256 为 `96bda1fcdd8a8360c6a0d3fc724cf6856112b0e49e8abe0cd9fa17617faa72c8`。

## 结果

```text
states: 215 generated, 108 distinct, 0 left on queue, depth 2
actions (times enabled): Done=107 Evaluate=107
VERDICT: PASS
states: 217 generated, 109 distinct, 0 left on queue, depth 2
actions (times enabled): Done=108 Evaluate=108
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for i in 36 { if i == 8 || i == 13 || i == 18 || i == 23 { if s[i] != '-' { return "separator"; } }` 改为 `    for i in 36 { if i == 8 || i == 13 || i == 18 || i == 24 { if s[i] != '-' { return "separator"; } }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
