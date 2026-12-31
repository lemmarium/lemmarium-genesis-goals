module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Order.Fin.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (a : Fin n → ℝ),
    (∀ i : Fin n, 0 ≤ a i) →
    Finset.univ.sum (fun k : Fin n =>
      ((Finset.univ.filter (fun j : Fin n => j ≤ k)).prod a) ^ ((1 : ℝ) / ((k.val + 1 : Nat) : ℝ))) ≤
      Real.exp 1 * Finset.univ.sum a
