module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Order.Interval.Finset.Nat
@[expose] public def GoalStatement : Prop :=
  ∀ n k : Nat, 1 ≤ k → k ≤ n →
    ∃ p : Nat, Nat.Prime p ∧ k < p ∧ p ∣ (Finset.Icc (n + 1) (n + k)).prod id
