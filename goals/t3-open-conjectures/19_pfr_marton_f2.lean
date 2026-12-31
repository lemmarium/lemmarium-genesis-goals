module
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.Group.Pointwise.Finset.Basic
public import Mathlib.Data.Real.Basic
open scoped Pointwise in
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (A : Finset (Fin n → ZMod 2)) (K : ℝ),
    A.Nonempty →
    ((A + A).card : ℝ) ≤ K * (A.card : ℝ) →
    ∃ (H T : Finset (Fin n → ZMod 2)),
      (0 : Fin n → ZMod 2) ∈ H ∧
      (∀ x ∈ H, ∀ y ∈ H, x + y ∈ H) ∧
      H.card ≤ A.card ∧
      (T.card : ℝ) ≤ 2 * K ^ 12 ∧
      ∀ a ∈ A, ∃ t ∈ T, ∃ h ∈ H, a = t + h
