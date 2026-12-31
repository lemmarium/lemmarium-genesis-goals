module
public import Mathlib.NumberTheory.Divisors
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Ring.Parity
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat, 1 ≤ n → Odd n → (Nat.divisors n).sum id ≠ 2 * n
