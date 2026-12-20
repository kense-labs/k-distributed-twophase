# 有限域契约验证

- 实现提交 `84c2e2ae7506e2c59051864b82cc729d19019505`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为两阶段提交(2PC)协调器，仅当全部参与者均投 YES(1) 时决议 COMMIT，任一 NO(2) 或失联(0) 强制全局 ABORT。
- [独立判据及枚举](model.k) 生成 27 个观察值，期望为真的有 1 个，为假的有 26 个。
- 输入边界为3 参与者投票状态(0=失联/1=YES/2=NO)全部 27 种组合与零参与者边界共 30 组 2PC 决议。
- 契约文件 SHA-256 为 `0a5d1fbc7de6042dad05ccb6b5ed80c09e608185fec347ffa95f78822bf2c586`。

## 结果

```text
states: 53 generated, 27 distinct, 0 left on queue, depth 2
actions (times enabled): Done=26 Evaluate=26
VERDICT: PASS
states: 55 generated, 28 distinct, 0 left on queue, depth 2
actions (times enabled): Done=27 Evaluate=27
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if yes_cnt == n {` 改为 `    if yes_cnt > (n / 2) {` 后，第 4 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
