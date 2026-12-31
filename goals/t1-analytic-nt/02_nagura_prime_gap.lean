module
public import Mathlib.Data.Nat.Prime.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ x : Nat, 25 ≤ x → ∃ p : Nat, Nat.Prime p ∧ x < p ∧ 5 * p < 6 * x
