# 有限域契约验证

- 实现提交 `bb870ffb362b1ed75ab9e2f3500a75a7d89809f8`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为位图索引按位逻辑计算器，支持 AND/OR/AND_NOT 组合并计算精确命中行数(popcount)与首个命中行号。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 48 个，为假的有 16 个。
- 输入边界为操作码 0..3 与 4 位位图掩码组合共 64 组位图查询。
- 契约文件 SHA-256 为 `5aa4d0c0a820c48032d68424659f7f6c8fd815574b18461d286accfa6180fe21`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if op < 0 || op > 2 {` 改为 `    if op < 0 || op >= 2 {` 后，第 32 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
