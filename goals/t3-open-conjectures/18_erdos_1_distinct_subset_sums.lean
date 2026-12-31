module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Real.Basic
@[expose] public def GoalStatement : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∀ (N : Nat) (A : Finset Nat),
      1 ≤ A.card →
      (∀ a ∈ A, 1 ≤ a ∧ a ≤ N) →
      (∀ S : Finset Nat, S ⊆ A → ∀ T : Finset Nat, T ⊆ A → S.sum id = T.sum id → S = T) →
      c * (2 : ℝ) ^ A.card ≤ (N : ℝ)
