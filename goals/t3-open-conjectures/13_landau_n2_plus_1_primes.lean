module
public import Mathlib.Data.Nat.Prime.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ N : Nat, ∃ n : Nat, N ≤ n ∧ Nat.Prime (n ^ 2 + 1)
