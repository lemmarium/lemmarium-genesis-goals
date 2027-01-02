# `lemmarium-genesis-goals`

**Lemmarium 官方创世数学题库**（`genesis-goals.cbor.zst` 源码仓库，遵循 `spec-v1.0.0-rc17`，锁定底座 **`mathlib-v4.36.0`**）。

> **定位与使命**：Lemmarium 不向特权地址随意预挖分发创世 QED，而是将初始供给直接锁进面向全球开放的公共数学赏金武器库，聚焦 **Mathlib `v4.36.0` 尚未收录的高杠杆定理**。每一道被攻克的题目都会立即沉淀为永久、经 Lean 4.36.0 内核认证的 `Stub.lean` 武器，供全网研究者通过 `--dep` 与模式二递归归因（`0x22 GOAL_DECOMPOSE`）复用。

---

## 四层题库结构（共 92 道精选题目 · `210,000 QED`）

| 层级 | 目录 | 题数与赏金池 | 定位与代表题目 |
| :--- | :--- | :---: | :--- |
| **T0 · 入门引导** | `goals/t0-onboarding/` | **6**（`100 QED`） | 轻量自包含热身题，用于端到端跑通 `sync-catalog → shake → check --local → goal-commit → submit-proof` 全流程 |
| **T1 · 基础武器库** | `goals/t1-analytic-nt/`<br>`goals/t1-combinatorics/`<br>`goals/t1-analysis-algebra/` | **44**（`19,900 QED`） | **Mathlib `v4.36.0` 缺失的高复用经典武器**：显式切比雪夫 / Rosser–Schoenfeld / Mertens / Nagura 素数界、Pólya–Vinogradov、大筛法、Erdős–Moser (#1)、Lindström Sidon (#30)、Sylvester–Schur、Lebesgue–Nagell、Erdős–Szekeres、LYM、Sperner、EKR、Dilworth、Ramsey 上下界、Schur、向日葵引理 (#20)、Bollobás 双族定理、Dirac、Vizing、Brooks、Helly、Sylvester–Gallai、Robbins 斯特林界、Euler–Maclaurin、Hilbert、Chernoff、Lovász 局部引理、Hardy、Carleman、Wirtinger、Khintchine、Borsuk–Ulam、纳什均衡 |
| **T2 · 经典大定理与前沿移植** | `goals/t2-flagship-theorems/` | **25**（`50,000 QED`） | Mathlib `v4.36.0` 尚未形式化的里程碑定理与前沿移植目标：**RH**、**GRH**、**ERH (`NumberField.dedekindZeta`)**、素数定理 $\psi$/$\pi$、de la Vallée Poussin 无零点区域、Mertens 第二定理、Brun 常数收敛、Legendre 三平方和、Mihăilescu（Catalan 猜想）、Apéry $\zeta(3)$ 无理性、Lindemann $\pi$ 超越性、陈景润定理、Helfgott 弱哥德巴赫、Green–Tao、Maynard–Tao $H \le 246$、Van der Waerden、Kővári–Sós–Turán、Roth 3-AP、黄皓敏感度猜想、Cap Set、陶哲轩 Erdős 偏差问题、Perron–Frobenius、Weyl 均匀分布、Brouwer 不动点 |
| **T3 · 公开猜想与前沿丰碑** | `goals/t3-open-conjectures/` | **17**（`140,000 QED`） | 标志性未解猜想与现代前沿验证标杆：**强哥德巴赫猜想**、孪生素数猜想、Legendre 猜想、Collatz 猜想、**abc 猜想**、**Beal 猜想**、**Artin 原根猜想（无条件）**、Landau $n^2+1$ 素数、Polignac 猜想、Brocard 问题 (OEIS A146968)、Sophie Germain 素数 (OEIS A005384)、$e+\pi$ 无理性、Erdős–Straus 猜想、奇完全数、**Erdős #1 (OEIS A276661)**、**PFR / Marton 猜想 (2023)**、**Campos–Griffiths–Morris–Sahasrabudhe 指数 Ramsey 改进 (2023)** |

---

## 题面硬性规范（`SPEC-02 PROP_ONLY`）

`goals/**/*.lean` 下的每一份创世题面文件都**必须**满足以下 5 条标准：

1. **第 1 行必须为 `module`**，紧接着只允许最小化的 `public import <MathlibModule>` 语句（严禁裸写 `import Mathlib`，严禁引入外部非标准库）。
2. **唯一公开入口**：仅导出 `@[expose] public def GoalStatement : Prop := ...`，内部**零策略块（禁止 `by`）**、**零禁用逃逸构造**（禁止 `sorry`、`axiom`、`native_decide`、`#eval`、`unsafe`、`meta` 等）。
3. **100% 自包含的纯 Mathlib 类型**：不依赖任何隐藏的项目私有定义，确保全球任意数学家或自动证明器都能无歧义地阅读并独立构造匹配 `GoalStatement`（或 `¬ GoalStatement`）的证明。
4. **零形式化漏洞**：必须通过红队审题核查，排除 `Nat` 截断减法、`Real.log 0 = 0`、空 `Finset` 退化、缺失正性/奇偶条件以及意外被 1 行 `REFUTED` 反证击穿的隐患。详见 [CONTRIBUTING.md](CONTRIBUTING.md)。
5. **通过参考 Oracle 验证**：在 Lean `v4.36.0` + Stripped Mathlib `v4.36.0` 下通过 `LemmariumRunner.verify_goal_create`，且 T1–T3 题目必须通过反平凡性探针审查（确认非 Mathlib 已有平凡结论）。

---

## 本地审计与创世导出

```bash
# 1. 静态 Schema、规范化、逃逸扫描与体积预算检查（跨平台）
python3 scripts/audit_goals.py --manifest manifest.toml --static-only

# 2. 完整 Lean 4.36.0 + Stripped Mathlib v4.36.0 内核校验与反平凡性审计（Linux / WSL2）
python3 scripts/audit_goals.py \
  --manifest manifest.toml \
  --harness-dir ../lemmarium/harness \
  --foundation-dir /path/to/foundation \
  --check-trivial

# 3. 导出规范的 `[[goals]]` TOML 片段（供 `lemmarium-genesis ceremony` 使用）
python3 scripts/build_genesis_goals.py \
  --manifest manifest.toml \
  --out-toml build/genesis-goals-snippet.toml

# 或直接在 `lemmarium-genesis devnet` 中通过 `--goals-manifest manifest.toml` 编译生成 `genesis-goals.cbor.zst`
```

---

## 协议与许可

与主仓 `lemmarium` 一致，采用 `Apache-2.0 OR MIT` 双重许可。
