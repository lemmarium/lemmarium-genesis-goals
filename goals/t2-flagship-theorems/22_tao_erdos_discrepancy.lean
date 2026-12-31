module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Order.Interval.Finset.Nat
@[expose] public def GoalStatement : Prop :=
  ∀ f : Nat → Int,
    (∀ n : Nat, f n = 1 ∨ f n = -1) →
    ∀ C : Nat, ∃ d n : Nat, 1 ≤ d ∧ 1 ≤ n ∧
      C < Int.natAbs ((Finset.Icc 1 n).sum (fun k => f (k * d)))
