module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Order.Fin.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (p : ℝ) (n : Nat) (a : Fin n → ℝ),
    1 < p →
    (∀ i : Fin n, 0 ≤ a i) →
    Finset.univ.sum (fun k : Fin n =>
      ((Finset.univ.filter (fun j : Fin n => j ≤ k)).sum a / ((k.val + 1 : Nat) : ℝ)) ^ p) ≤
      (p / (p - 1)) ^ p * Finset.univ.sum (fun k : Fin n => (a k) ^ p)
