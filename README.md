# `lemmarium-genesis-goals`

Official **Genesis Mathematical Arsenal** (`genesis-goals.cbor.zst` source repository) for **Lemmarium** (`spec-v1.0.0-rc17`, pinned foundation **`mathlib-v4.36.0`**).

> **Mission**: Rather than distributing genesis QED arbitrarily, Lemmarium locks its initial genesis supply directly into a curated public bounty arsenal of **high-leverage theorems missing from Mathlib `v4.36.0`**. Every solved goal immediately becomes a permanent, certified `Stub.lean` weapon reusable by the entire community via `--dep` and Mode-2 recursive attribution (`0x22 GOAL_DECOMPOSE`).

---

## Four-Tier Arsenal Structure (100 Curated Goals · `250,000 QED`)

| Tier | Directories | Count & Escrow | Purpose & Highlights |
| :--- | :--- | :---: | :--- |
| **T0 · Onboarding** | `goals/t0-onboarding/` | **6** (`100 QED`) | Fast, self-contained warmup problems verifying `sync-catalog → shake → check --local → goal-commit → submit-proof` end-to-end |
| **T1 · Foundational Arsenal** | `goals/t1-analytic-nt/`<br>`goals/t1-combinatorics/`<br>`goals/t1-analysis-algebra/` | **44** (`19,900 QED`) | High-leverage classical weapons **missing from Mathlib `v4.36.0`**: explicit Chebyshev/Rosser–Schoenfeld/Mertens/Nagura bounds, Pólya–Vinogradov, Large Sieve, Erdős–Moser (#1), Lindström Sidon (#30), Sylvester–Schur, Lebesgue–Nagell, Erdős–Szekeres, LYM, Sperner, EKR, Dilworth, Ramsey upper/lower, Schur, Sunflower (#20), Bollobás Two-Families, Dirac, Vizing, Brooks, Helly, Sylvester–Gallai, Robbins Stirling, Euler–Maclaurin, Hilbert, Chernoff, Lovász Local Lemma, Hardy, Carleman, Wirtinger, Khintchine, Borsuk–Ulam, Nash Equilibrium |
| **T2 · Proved Giants & GRH/ERH** | `goals/t2-flagship-theorems/`<br>`goals/t2-grh-erh/` | **30** (`50,000 QED`) | **22 unconditional proved landmarks** (PNT $\psi$/$\pi$, de la Vallée Poussin zero-free region, Mertens 2nd, Brun, Legendre 3-squares, Mihăilescu, Apéry $\zeta(3)$, Lindemann $\pi$, Chen, Helfgott Ternary Goldbach, Green–Tao, Maynard–Tao $H \le 246$, Van der Waerden, Kővári–Sós–Turán, Roth 3-AP, Huang Sensitivity, Cap Set, Tao Erdős Discrepancy, Perron–Frobenius, Weyl Equidistribution, Brouwer) **+ 8 proved GRH/ERH conditional theorems & criteria** (Robin, Lagarias, Von Koch, Schoenfeld explicit RH, Cramér RH gaps, Bach GRH least QNR, GRH PNT in AP, Hooley ERH Artin) |
| **T3 · Open Monuments & Frontier** | `goals/t3-open-conjectures/` | **20** (`180,000 QED`) | Iconic unsolved conjectures & modern frontier verification benchmarks: Strong Goldbach, Twin Prime, Legendre, Collatz, RH, **GRH**, **ERH**, **abc**, **Beal**, **Artin (unconditional)**, Landau $n^2+1$, Polignac, Brocard (OEIS A146968), Sophie Germain (OEIS A005384), $e+\pi$ irrationality, Erdős–Straus, Odd Perfect Numbers, **Erdős #1 (OEIS A276661)**, **PFR / Marton's Conjecture (2023)**, **Campos–Griffiths–Morris–Sahasrabudhe Exponential Ramsey (2023)** |

---

## Strict Statement Standards (`SPEC-02 PROP_ONLY`)

Every goal file under `goals/**/*.lean` MUST satisfy:

1. **Line 1 is `module`**, followed exclusively by minimal `public import <MathlibModule>` statements (strictly NO bare `import Mathlib`, NO custom external libraries).
2. **Single public entry point**: `@[expose] public def GoalStatement : Prop := ...` with **zero inline tactics (`by`)** and **zero forbidden constructs** (`sorry`, `axiom`, `native_decide`, `#eval`, `unsafe`, `meta`, etc.).
3. **100% self-contained pure-Mathlib types**: no hidden project-local definitions so any mathematician or prover can read and verify `GoalStatement` with zero ambiguity.
4. **Zero formalization loopholes**: audited against `Nat` truncated subtraction, `Real.log 0 = 0`, empty `Finset` degeneracies, missing positivity/parity guards, and accidental `REFUTED` counterexamples. See [CONTRIBUTING.md](CONTRIBUTING.md).
5. **Verified by the Reference Oracle**: passes `LemmariumRunner.verify_goal_create` under Lean `v4.36.0` + Stripped Mathlib `v4.36.0` AND passes the anti-triviality probe (for T1–T3).

---

## Running Local Audit & Exporting for `init-network`

```bash
# 1. Static schema, canonicalization, escape-scan & size-budget check (cross-platform)
python3 scripts/audit_goals.py --manifest manifest.toml --static-only

# 2. Full Lean 4.36.0 + Stripped Mathlib v4.36.0 verification & anti-triviality audit (Linux / WSL2)
python3 scripts/audit_goals.py \
  --manifest manifest.toml \
  --harness-dir ../lemmarium/harness \
  --foundation-dir /path/to/foundation \
  --check-trivial

# 3. Export canonical `[[goals]]` TOML section (or `genesis-goals.cbor.zst` preview) for `lemmarium-node init-network`
python3 scripts/build_genesis_goals.py \
  --manifest manifest.toml \
  --out-toml build/genesis-goals-snippet.toml \
  --out-cbor-zst build/genesis-goals.cbor.zst
```

---

## License

Dual-licensed under `Apache-2.0 OR MIT` (matching `lemmarium`).
