# 有限域契约验证

- 实现提交 `49a0ed55875e328ade971d24c29872141ac5db82`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为IEEE CRC-32，支持分段续算与预期校验和比对。
- [独立判据及枚举](model.k) 生成 82 个观察值，期望为真的有 10 个，为假的有 72 个。
- 输入边界为标准测试串每个切分点及每个单比特错误。
- 契约文件 SHA-256 为 `16f19c828cacf69be141b605222ab4a8d43e6c6b0c0163a3afbe2d53959a8798`。

## 结果

```text
states: 163 generated, 82 distinct, 0 left on queue, depth 2
actions (times enabled): Done=81 Evaluate=81
VERDICT: PASS
states: 165 generated, 83 distinct, 0 left on queue, depth 2
actions (times enabled): Done=82 Evaluate=82
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    for c in s { state ^= c as u32; for j in 8 { if (state & 1) != 0 { state = (state >> 1) ^ 0xedb88320; } else { state >>= 1; } } }` 改为 `    for c in s { state ^= c as u32; for j in 8 { if (state & 1) != 0 { state = (state >> 1) ^ 0xedb88321; } else { state >>= 1; } } }` 后，第 0 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
