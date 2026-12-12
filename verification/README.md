# 有限域契约验证

- 实现提交 `a1da35254b3d783e551fd856b7b9414e29ed8804`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为解析规范 UUID 文本并输出小写，支持固定 16 字节与操作系统随机源生成 v4。输入不足或熵源失败保留输出。
- [独立判据及枚举](model.k) 生成 430 个观察值，期望为真的有 293 个，为假的有 137 个。
- 输入边界为108 个文本位置与字符组合，追加 256 种字节序列逐位核对 v4 版本、变体、负载和输入不变，另有 0 至 32 字节与两种来源状态的 66 项。端到端调用系统随机源，不证明随机性、唯一性或操作系统实现。
- 契约文件 SHA-256 为 `a03c9af3aae3d73ecfd69fb9a27f11c7cb947dd2eab332689a3c345d5c23ec9c`。

## 结果

```text
states: 859 generated, 430 distinct, 0 left on queue, depth 2
actions (times enabled): Done=429 Evaluate=429
VERDICT: PASS
states: 861 generated, 431 distinct, 0 left on queue, depth 2
actions (times enabled): Done=430 Evaluate=430
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if !ready || source.len != 16` 改为 `if source.len != 16` 后，第 380 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
