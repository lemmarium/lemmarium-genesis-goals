# 题库贡献与形式化红队审题指南

欢迎数学家、Lean 4 形式化研究者与 AI4Math 团队补充 Mathlib `v4.36.0` 缺失的高价值定理，或对现有题面开展形式化漏洞审计！

> **为什么红队审题至关重要**：在 Lemmarium 协议中，证明者既可以通过证明 `GoalStatement`（**`PROVED`**）领赏，也可以通过证伪 `¬ GoalStatement`（**`REFUTED`**）领赏。哪怕只漏写一个边界假设（例如 `n ≥ 4` 或 `0 < x`）或者不小心写进 `Nat` 截断减法，都可能把一道著名难题变成 1 行就能击穿的反证漏洞！

---

## Devnet 积累期选题原则（搬运必读）

- **聚焦前沿与高复用定理（不设 T0、宁缺毋滥）**：优先搬运 Mathlib `v4.36.0` 缺失的高杠杆基础引理、经典专题定理与现代前沿重要结果（**仅限 `T1 / T2 / T3`**，预算分别为 **`50k (10%) / 75k (15%) / 200k (40%) QED`**，目标题量 **`500 / 250 / 100` 题**，参考均价 **`100 / 300 / 2,000 QED`**；其中 **GRH、ERH、abc 猜想、PFR (2023)、指数 Ramsey (2023)** 等前沿结果均属 **T3** 级别）。
- **拒绝粗暴大计算题**：严禁搬运无数学结构价值、仅靠 `decide +kernel` 暴力穷举或机械打表的大计算命题。
- **不自动新增 `T4`**：剩余 **`175k QED`**（占总盘 35%）全额预留给 **T4 顶级开放问题**，由 Mainnet 上线前人工精审与锁定，社区/Agent 搬运 PR 请勿改动 `T4`。

---

## 10 条形式化红队核对清单

在提交新增或修改 `goals/**/*.lean` 的 PR 前，请逐条核对以下全部 10 项：

1. **杜绝 `Nat` 截断减法（`-`）陷阱**：优先写成加法等式/不等式（如写 `x ^ a = y ^ b + 1` 而非 `x ^ a - y ^ b = 1`；写 `a + b ≤ c` 而非 `a ≤ c - b`），或显式提升到 `Int` / `Real`。
2. **杜绝除零与 `Real.log 0 = 0` 陷阱**：为所有分母补齐防护前提（如 `q ≠ 0`、`x > 0`、`x ≥ 2`、`x ≥ 17` 等），并确保凡是除以 `Real.log x` 的位置都满足 `Real.log x > 0`。
3. **杜绝空全称量化与空 `Finset` 退化**：逐一检查小边界值（`n = 0`、`n = 1`、`k = 0`、空图、空集合），同时确认前提集合非空且小规模情形均满足结论。
4. **杜绝 `Int` / `Nat` 整数除法截断歧义**：凡涉及精确分数比例，一律改写为精确乘法不等式或提升为 `Real` / `Rat`（如 `5 * p < 6 * x` 或 `(p : ℝ) < (6 / 5 : ℝ) * x`）。
5. **杜绝与 Mathlib `v4.36.0` 已有定理隐式重复**：通过 `scripts/audit_goals.py --check-trivial` 与 Mathlib 检索，确认 T1/T2 题目未被 Mathlib `v4.36.0` 以其他名称或更强形式收录。
6. **严格遵守纯 `PROP_ONLY` 语法**：
   - 第 1 行必须为 `module`；
   - 只写最小化的 `public import <MathlibModule>`（严禁裸写 `import Mathlib`）；
   - 仅允许唯一公开声明：`@[expose] public def GoalStatement : Prop := ...`；
   - `GoalStatement` 内严禁出现 `by` 策略块；
   - 严禁依赖 `GoalStatement` 外部的 `private def` 辅助定义（如有轻量辅助逻辑，用 `let` / `fun` 内联进 `GoalStatement` 内部，确保外部证明者可直接写出完全等价的独立定理类型）。
7. **数学常数与文献忠实度**：将经典显式常数与原始论文交叉核对（如 Rosser & Schoenfeld 1962、Nagura 1952、Robbins 1955、Erdős 1947），并在 `manifest.toml` 中注明文献出处。
8. **在 `-DautoImplicit=false` 下良类型**：在 `GoalStatement` 中显式绑定所有变量及其类型，不依赖隐式自动绑定。
9. **稳定的规范 `goal_id`**：采用 `<tier>/<domain>/<slug>` 格式，仅允许小写 ASCII 字母、数字、`-` 和 `/`（例如 `t1/nt/nagura-prime-gap`）；网络创世冻结后绝不重命名已有 `goal_id`。
10. **体积与协议硬限**：单道 `.lean` 题面须远小于 `32 KiB`（`SPEC-01` 单题硬顶），整包 Zstd 压缩后的 `genesis-goals.cbor.zst` 须远小于 `1 MiB`。
