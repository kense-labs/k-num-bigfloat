# 有限域契约验证

- 实现提交 `33f905419f8abbd109b0e0d8eac0bf11bd7783bb`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为十进制浮点文本解析、规范化与中点取偶舍入，支持 1–1000000 位有效数字，非零规范指数绝对值最多 999999，输入指数绝对值最多十亿。精确模式拒绝舍入损失，失败不追加。零规范化为 0e0。不含二进制浮点、特殊值和通用算术。
- [独立判据及枚举](model.k) 生成 288 个观察值，期望为真的有 242 个，为假的有 46 个。
- 输入边界为16 个含中点、长尾、正负指数及零的十进制数、九档精度和两种策略，对照 Python Decimal 离线生成的系数、指数及损失标志。端到端另测 4097 位、进位越界、非法格式及重放。
- 契约文件 SHA-256 为 `d214b365e4f0760fdde08016c7a9359ef933d7cba6c5216a346842537d4c5697`。

## 结果

```text
states: 575 generated, 288 distinct, 0 left on queue, depth 2
actions (times enabled): Done=287 Evaluate=287
VERDICT: PASS
states: 577 generated, 289 distinct, 0 left on queue, depth 2
actions (times enabled): Done=288 Evaluate=288
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `guard_digit > 53` 改为 `guard_digit >= 53` 后，第 90 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
