module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Algebra.Ring.Parity
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat, 7 ≤ n → Odd n →
    ∃ p q r : Nat, Nat.Prime p ∧ Nat.Prime q ∧ Nat.Prime r ∧ p + q + r = n
