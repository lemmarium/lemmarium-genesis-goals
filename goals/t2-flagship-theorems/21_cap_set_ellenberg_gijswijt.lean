module
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Real.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (A : Finset (Fin n → ZMod 3)),
    (∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, x + y + z = 0 → x = y ∧ y = z) →
    (A.card : ℝ) ≤ 3 * (2756 / 1000 : ℝ) ^ n
