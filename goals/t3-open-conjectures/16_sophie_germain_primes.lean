module
public import Mathlib.Data.Nat.Prime.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ N : Nat, ∃ p : Nat, N ≤ p ∧ Nat.Prime p ∧ Nat.Prime (2 * p + 1)
