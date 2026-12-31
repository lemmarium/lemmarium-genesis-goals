# Contributing & Red-Team Statement Audit Guide

We welcome mathematicians, Lean 4 formalizers, and AI4Math researchers to propose new Mathlib-missing theorems or audit existing statements for subtle formalization bugs!

> **Why red-team auditing matters**: On Lemmarium, a prover can claim a bounty either by **PROVED** (`GoalStatement`) or **REFUTED** (`¬ GoalStatement`). A single missing hypothesis (like `n ≥ 4` or `0 < x`) or an unintended `Nat` truncated subtraction can turn a hard conjecture into a 1-line refutation!

---

## 10-Point Formalization Red-Team Checklist

Before opening a PR adding or modifying a goal in `goals/**/*.lean`, verify ALL ten items:

1. **No `Nat` truncated subtraction (`-`) traps**: Prefer additive forms (`x ^ a = y ^ b + 1` instead of `x ^ a - y ^ b = 1`; `a + b ≤ c` instead of `a ≤ c - b`) or explicitly cast to `Int` / `Real`.
2. **No division-by-zero / `Real.log 0 = 0` traps**: Guard every denominator (`q ≠ 0`, `x > 0`, `x ≥ 2`, `x ≥ 17`, etc.) and verify that `Real.log x > 0` wherever you divide by `Real.log x`.
3. **No vacuous universal quantification or empty `Finset` bugs**: Check boundary values (`n = 0`, `n = 1`, `k = 0`, empty graphs, empty sets). Verify both that the hypothesis set is non-empty AND that small cases satisfy the conclusion!
4. **No `Int`/`Nat` integer division truncation ambiguity**: Write exact multiplicative equalities or cast to `Real` / `Rat` whenever exact fractions matter (e.g., `5 * p < 6 * x` or `(p : ℝ) < (6 / 5 : ℝ) * x`).
5. **No hidden Mathlib `v4.36.0` duplicates**: Confirm via `scripts/audit_goals.py --check-trivial` and Mathlib search that T1/T2 theorems are NOT already proved under another name in Mathlib `v4.36.0`.
6. **Pure `PROP_ONLY` syntax**:
   - Line 1 MUST be `module`.
   - Use minimal `public import <MathlibModule>` lines (never bare `import Mathlib`).
   - Only one public declaration: `@[expose] public def GoalStatement : Prop := ...`.
   - Zero `by` tactics inside `GoalStatement`.
   - Zero `private def` dependencies required outside `GoalStatement` (inline tiny helpers via `let` / `fun` inside `GoalStatement` so any prover can state an identical standalone theorem type cleanly).
7. **Exact mathematical fidelity**: Cross-check classical constants against primary literature (e.g., Rosser & Schoenfeld 1962, Nagura 1952, Robbins 1955, Erdős 1947) and cite references in `manifest.toml`.
8. **Well-typed under `-DautoImplicit=false`**: Explicitly bind all variables and types in `GoalStatement`.
9. **Stable canonical `goal_id`**: Format `<tier>/<domain>/<slug>` using lowercase ASCII, digits, `-`, and `/` (e.g., `t1/nt/nagura-prime-gap`). Never rename an existing `goal_id` once frozen for a live network.
10. **Size & protocol limits**: Each `.lean` statement must stay well below `32 KiB` (`SPEC-01`), and the full Zstd-compressed `genesis-goals.cbor.zst` must stay well below `1 MiB`.
