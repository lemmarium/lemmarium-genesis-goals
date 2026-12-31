module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Algebra.Ring.Parity
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat, 4 ≤ n → Even n →
    ∃ p q : Nat, Nat.Prime p ∧ Nat.Prime q ∧ p + q = n
