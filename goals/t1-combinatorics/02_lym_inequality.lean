module
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Real.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (F : Finset (Finset (Fin n))),
    (∀ A ∈ F, ∀ B ∈ F, A ⊆ B → A = B) →
    F.sum (fun A => (1 : ℝ) / (Nat.choose n A.card : ℝ)) ≤ 1
