# `lemmarium-genesis-goals`

Official **Genesis Mathematical Arsenal** (`genesis-goals.cbor.zst` source repository) for **Lemmarium** (`spec-v1.0.0-rc17`, pinned foundation **`mathlib-v4.36.0`**).

> **Mission**: Rather than distributing genesis QED arbitrarily, Lemmarium locks its initial genesis supply directly into a curated public bounty arsenal of **high-leverage theorems missing from Mathlib `v4.36.0`**. Every solved goal immediately becomes a permanent, certified `Stub.lean` weapon reusable by the entire community via `--dep` and Mode-2 recursive attribution (`0x22 GOAL_DECOMPOSE`).

---

## Four-Tier Arsenal Structure

| Tier | Directory | Purpose | Target Audience |
| :--- | :--- | :--- | :--- |
| **T0 · Onboarding** | `goals/t0-onboarding/` | Fast, self-contained warmup problems (elementary number theory, algebra, inequalities) | New human researchers & AI Provers verifying `sync-catalog → shake → check --local → goal-commit → submit-proof` end-to-end |
| **T1 · Foundational Arsenal** | `goals/t1-analytic-nt/`<br>`goals/t1-combinatorics/`<br>`goals/t1-analysis-algebra/` | High-leverage classical theorems **missing from Mathlib `v4.36.0`** (explicit prime/Chebyshev/Mertens bounds, Sylvester–Schur, Erdős–Szekeres, LYM, Sperner, Erdős–Ko–Rado, Dilworth, Ramsey bounds, Schur, Robbins Stirling, Euler–Maclaurin, Hilbert inequality, etc.) | Core community weapon building — unlocks multi-hop `--dep` chains for harder theorems |
| **T2 · Flagship Formalizations** | `goals/t2-flagship-theorems/` | Landmark proved theorems not yet formalized in Mathlib `v4.36.0` (Prime Number Theorem, explicit Rosser–Schoenfeld & de la Vallée Poussin zero-free region, Brun's theorem, Legendre's three-square theorem, Mihăilescu's theorem, Van der Waerden, Roth 3-AP, Kővári–Sós–Turán, Perron–Frobenius, Brouwer fixed point, Weyl equidistribution) | Serious formalization engineering & `0x22` multi-team collaborative decompositions |
| **T3 · Open Conjectures** | `goals/t3-open-conjectures/` | Iconic unsolved mathematical conjectures with airtight, pure-Mathlib statements (Strong Goldbach, Twin Prime, Legendre, Collatz, Riemann Hypothesis, Erdős–Straus, Odd Perfect Numbers) | Long-term cultural & scientific landmarks open to continuous `0x21 GOAL_SPONSOR` funding and `0x22` decomposition routes |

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
