module
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Real.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (m : Nat) (A B : Fin m → Finset Nat),
    (∀ i : Fin m, Disjoint (A i) (B i)) →
    (∀ i j : Fin m, i ≠ j → ¬ Disjoint (A i) (B j)) →
    Finset.univ.sum (fun i : Fin m =>
      (1 : ℝ) / (Nat.choose ((A i).card + (B i).card) (A i).card : ℝ)) ≤ 1
