module
public import Mathlib.Data.Nat.Prime.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat, 1 ≤ n → ∃ p : Nat, Nat.Prime p ∧ n ^ 2 < p ∧ p < (n + 1) ^ 2
