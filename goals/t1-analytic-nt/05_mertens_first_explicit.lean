module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Algebra.Order.Floor.Ring
@[expose] public def GoalStatement : Prop :=
  ∀ x : ℝ, 2 ≤ x →
    |((Finset.Icc 1 (Nat.floor x)).filter Nat.Prime).sum (fun p => Real.log (p : ℝ) / (p : ℝ)) - Real.log x| ≤ 2
