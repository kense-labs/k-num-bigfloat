# k-num-bigfloat

K0166 · 高精度浮点 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

十进制浮点文本解析、规范化与中点取偶舍入，支持 1–1000000 位有效数字，非零规范指数绝对值最多 999999，输入指数绝对值最多十亿。精确模式拒绝舍入损失，失败不追加。零规范化为 0e0。不含二进制浮点、特殊值和通用算术。

## 使用与验证

在消费项目运行 `k add kense-labs/k-num-bigfloat` 和 `k lock`，然后在源码中使用 `import num_bigfloat;`。

[实现](num_bigfloat.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

16 个含中点、长尾、正负指数及零的十进制数、九档精度和两种策略，对照 Python Decimal 离线生成的系数、指数及损失标志。端到端另测 4097 位、进位越界、非法格式及重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
