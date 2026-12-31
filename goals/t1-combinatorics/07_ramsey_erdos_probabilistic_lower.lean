module
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Finset.Card
@[expose] public def GoalStatement : Prop :=
  ∀ (k N : Nat), 2 ≤ k → Nat.choose N k * 2 < 2 ^ Nat.choose k 2 →
    ∃ c : Fin N → Fin N → Bool,
      (∀ u v, c u v = c v u) ∧
      ∀ A : Finset (Fin N), A.card = k →
        (∃ u ∈ A, ∃ v ∈ A, u ≠ v ∧ c u v = false) ∧
        (∃ u ∈ A, ∃ v ∈ A, u ≠ v ∧ c u v = true)
