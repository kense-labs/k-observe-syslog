# 有限域契约验证

- 实现提交 `6d59433e29caeae36458ce1b2f9ffd8b8d030031`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为RFC 5424 网络日志投递器，计算 PRI=facility*8+severity 并校验设施码（0..23）、严重级（0..7）与报文长度上限。
- [独立判据及枚举](model.k) 生成 36 个观察值，期望为真的有 4 个，为假的有 32 个。
- 输入边界为设施码、严重级、报文长度与传输队列配额共 48 组投递校验。
- 契约文件 SHA-256 为 `176439494dd17b67a92b087c1ed52bef3d4d4300de7ee1637191de0e5e11aaa9`。

## 结果

```text
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
states: 73 generated, 37 distinct, 0 left on queue, depth 2
actions (times enabled): Done=36 Evaluate=36
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let pri = observe_syslog_core::compute_pri(facility, severity);` 改为 `    let pri = facility * 4 + severity;` 后，第 19 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
