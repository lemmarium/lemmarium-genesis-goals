module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Real.Basic
@[expose] public def GoalStatement : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∃ k₀ : Nat,
    ∀ k : Nat, k₀ ≤ k →
      ∀ N : Nat, (4 - ε) ^ k ≤ (N : ℝ) →
        ∀ c : Fin N → Fin N → Bool, (∀ u v, c u v = c v u) →
          (∃ A : Finset (Fin N), A.card = k ∧ ∀ u ∈ A, ∀ v ∈ A, u ≠ v → c u v = true) ∨
          (∃ B : Finset (Fin N), B.card = k ∧ ∀ u ∈ B, ∀ v ∈ B, u ≠ v → c u v = false)
