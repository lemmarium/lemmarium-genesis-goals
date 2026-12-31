module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Real.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ N₀ : Nat, ∀ N : Nat, N₀ ≤ N →
      ∀ A : Finset (Fin N),
        (∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, x.val + z.val = 2 * y.val → x = y) →
        (A.card : ℝ) ≤ ε * (N : ℝ)
