# `lemmarium-genesis-goals`

**Lemmarium 官方创世数学题库**（`genesis-goals.cbor.zst` 源码仓库，遵循 `spec-v1.0.0-rc17`，锁定底座 **`mathlib-v4.36.0`**）。

> **定位与使命**：Lemmarium 不向特权地址随意预挖分发创世 QED，而是将初始供给直接锁进面向全球开放的公共数学赏金武器库，聚焦 **Mathlib `v4.36.0` 尚未收录的高杠杆定理**。每一道被攻克的题目都会立即沉淀为永久、经 Lean 4.36.0 内核认证的 `Stub.lean` 武器，供全网研究者通过 `--dep` 与模式二递归归因（`0x22 GOAL_DECOMPOSE`）复用。

---

## Devnet 社区搬运积累期原则与 Mainnet 总预算规划（`500,000 QED`）

> **当前阶段定位（Devnet 社区搬运积累期）**：本仓库正处于面向 Mainnet v1 的**高质量定理搬运与红队审题积累期**。搬运选题必须**聚焦前沿与经典的重要数学定理、高复用工具引理**（Mathlib `v4.36.0` 缺失、能沉淀为下游长期复用 `Stub.lean` 武器库的命题），**严格拒绝粗暴大计算/暴力穷举题**（如无数学结构价值的纯 `decide +kernel` 大数打表、机械枚举或单纯烧算力验证题）。

依据主仓 `SPEC-04` 与白皮书约定，**Mainnet v1 预定创世题池总预算为 `500,000 QED`**（主网 0 预挖，全额锁入开放题池；协议硬顶为单题 `≥ 1 QED`、单题源码 `≤ 32 KiB`、整包 `genesis-goals.cbor.zst` 压缩 `≤ 1 MiB` / 解压 `≤ 16 MiB`）。

### 四档预算与目标题量规划（搬运定分基准，不设 T0）

主网 `500,000 QED` 总预算分配为：**T1 `50,000 QED`（10%）· T2 `75,000 QED`（15%）· T3 `200,000 QED`（40%）· T4 开放问题 `175,000 QED`（35%）**（不另设 T0；Devnet 社区与 Agent 仅搬运 **T1 / T2 / T3**，合计目标 **`850` 题 · `325,000 QED`（65%）**，宁缺毋滥、拒绝凑数水题；剩余 **`175,000 QED`（35%）** 全额预留给 Mainnet 上线前人工设定的顶级开放问题）：

| 档位 | 总预算（占比） | 目标题量 | 参考均价 | 建议单题区间 | 搬运权限、选题导向与典型示例 |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **T1 · 基础核心引理与武器** | **`50,000 QED`**（10%） | **`500` 题** | **`100 QED`** | `50 ~ 200 QED` | **Devnet 开放搬运**｜Mathlib `v4.36.0` 缺失的高频通用引理与工具定理（如显式切比雪夫/Nagura/Mertens 界、大筛法、Erdős–Szekeres、Sperner、Chernoff、Lovász 局部引理等） |
| **T2 · 重要经典与专题定理** | **`75,000 QED`**（15%） | **`250` 题** | **`300 QED`** | `150 ~ 600 QED` | **Devnet 开放搬运**｜领域内关键经典定理、重要结构性命题与中型专题武器（如 Vizing、Brooks、Borsuk–Ulam、纳什均衡、Pólya–Vinogradov、Kővári–Sós–Turán、Roth 3-AP、黄皓敏感度定理等） |
| **T3 · 前沿重要结果与重大定理** | **`200,000 QED`**（40%） | **`100` 题** | **`2,000 QED`** | `1,000 ~ 5,000 QED` | **Devnet 开放搬运**｜前沿突破性成果、旗舰大定理与重大前沿问题（如 **GRH**、**ERH**、**abc 猜想**、PFR / Marton 猜想 (2023)、指数 Ramsey 改进 (2023)、素数定理 $\psi$/$\pi$、Green–Tao、Maynard–Tao、Helfgott 弱哥德巴赫、Cap Set 等；重磅定理适合结合 `0x22 GOAL_DECOMPOSE` 协作拆解） |
| **T4 · 顶级开放问题（人工锁定）** | **`175,000 QED`**（35%） | **人工精定**（约 `10~15` 题） | `12,000+ QED` | `10,000 ~ 30,000 QED` | **Devnet 期禁止社区/Agent 自动搬运**｜留待 Mainnet 上线前人工精挑、审定与最终标价的顶级开放问题与世纪丰碑（全员跨入 `≥ 10,000 QED` 旗舰外审档） |

### 协议放款档位锚点与搬运约束

- **协议结算门槛**（主网创世 `earned_bond_floor = 25 QED`）：
  - `25 ~ 9,999 QED`（中档 `TIER_MEDIUM`）：经中档缓冲期自动放款、免外审人数门禁，覆盖全部 **T1 / T2 / T3** 搬运题（任意一道 T1 解出即可覆盖 `25 QED` 节点质押底仓）；
  - `≥ 10,000 QED`（旗舰档 `TIER_FLAGSHIP`）：触发长延迟窗口与 `≥ 5` 外部复审节点门禁，仅授予 **T4** 人工锁定的顶级丰碑。
- **Agent 搬运铁律**：
  1. 社区与 Agent **只搬运 `T1 / T2 / T3`**，不设 T0，亦不新增或修改 `T4`；
  2. 单题赏金按上表参考区间定「参考分值」，严禁虚高标价抢占配额；Mainnet 创世冻结前会按各档实际收录题量做一次全盘人工复核与预算归一化；
  3. 严禁搬运无数学复用价值的粗暴大计算 / 暴力枚举题；
  4. 新增题目后必须运行 `python3 scripts/audit_goals.py --manifest manifest.toml --static-only`（有 Linux/WSL2 环境时再跑完整 `--check-trivial`）。

---

## 当前仓库已收录快照（92 题 · `210,000 QED` · 早期种子版）

> 注：当前 `manifest.toml` 中的早期 92 道种子题仍保留旧目录结构（含 Devnet 初期留存的 6 道 `t0-onboarding` 联调题），待 Mainnet 冻结前将统一移除 T0、按 `T1 / T2 / T3 / T4` 新规重新归类（如 GRH、ERH、abc 猜想等统一归入 **T3**，顶级旗舰丰碑人工锁定为 **T4**）并完成全盘预算归一化。

| 现有目录 / 对应规划档 | 目录 | 现收题数与赏金 | 当前单题区间 | 定位与代表题目 |
| :--- | :--- | :---: | :---: | :--- |
| **现目录 `t0`（主网前移除）** | `goals/t0-onboarding/` | **6**（`100 QED`） | `10 ~ 20 QED` | Devnet 初期留存的轻量联调热身题，用于跑通 `sync-catalog → shake → check --local → goal-commit → submit-proof` |
| **现目录 `t1` · 基础武器库** | `goals/t1-analytic-nt/`<br>`goals/t1-combinatorics/`<br>`goals/t1-analysis-algebra/` | **44**（`19,900 QED`） | `250 ~ 800 QED` | **Mathlib `v4.36.0` 缺失的高复用经典武器**：显式切比雪夫 / Rosser–Schoenfeld / Mertens / Nagura 素数界、Pólya–Vinogradov、大筛法、Erdős–Moser (#1)、Lindström Sidon (#30)、Sylvester–Schur、Lebesgue–Nagell、Erdős–Szekeres、LYM、Sperner、EKR、Dilworth、Ramsey 上下界、Schur、向日葵引理 (#20)、Bollobás 双族定理、Dirac、Vizing、Brooks、Helly、Sylvester–Gallai、Robbins 斯特林界、Euler–Maclaurin、Hilbert、Chernoff、Lovász 局部引理、Hardy、Carleman、Wirtinger、Khintchine、Borsuk–Ulam、纳什均衡 |
| **现目录 `t2` · 经典大定理与前沿移植** | `goals/t2-flagship-theorems/` | **25**（`50,000 QED`） | `1,000 ~ 5,500 QED` | Mathlib `v4.36.0` 尚未形式化的里程碑定理与前沿移植目标：**RH**、**GRH**、**ERH (`NumberField.dedekindZeta`)**、素数定理 $\psi$/$\pi$、de la Vallée Poussin 无零点区域、Mertens 第二定理、Brun 常数收敛、Legendre 三平方和、Mihăilescu（Catalan 猜想）、Apéry $\zeta(3)$ 无理性、Lindemann $\pi$ 超越性、陈景润定理、Helfgott 弱哥德巴赫、Green–Tao、Maynard–Tao $H \le 246$、Van der Waerden、Kővári–Sós–Turán、Roth 3-AP、黄皓敏感度猜想、Cap Set、陶哲轩 Erdős 偏差问题、Perron–Frobenius、Weyl 均匀分布、Brouwer 不动点 |
| **现目录 `t3`（未来拆入 T3 / T4）** | `goals/t3-open-conjectures/` | **17**（`140,000 QED`） | `4,000 ~ 20,000 QED` | 公开猜想与现代前沿成果（如 **abc 猜想**、**PFR / Marton 猜想 (2023)**、**指数 Ramsey 改进 (2023)**、强哥德巴赫、孪生素数、Legendre、Collatz、Beal、Artin、Landau $n^2+1$、Polignac、Brocard、Sophie Germain、$e+\pi$ 无理性、Erdős–Straus、奇完全数、Erdős #1） |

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
