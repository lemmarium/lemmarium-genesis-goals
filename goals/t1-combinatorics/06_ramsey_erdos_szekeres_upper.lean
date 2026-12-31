module
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Finset.Card
@[expose] public def GoalStatement : Prop :=
  ∀ (s t : Nat) (c : Fin (Nat.choose (s + t) s) → Fin (Nat.choose (s + t) s) → Bool),
    (∀ u v, c u v = c v u) →
    (∃ A : Finset (Fin (Nat.choose (s + t) s)),
      A.card = s + 1 ∧ ∀ u ∈ A, ∀ v ∈ A, u ≠ v → c u v = true) ∨
    (∃ B : Finset (Fin (Nat.choose (s + t) s)),
      B.card = t + 1 ∧ ∀ u ∈ B, ∀ v ∈ B, u ≠ v → c u v = false)
