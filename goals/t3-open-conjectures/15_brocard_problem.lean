module
public import Mathlib.Data.Nat.Factorial.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ n m : Nat, Nat.factorial n + 1 = m ^ 2 → n = 4 ∨ n = 5 ∨ n = 7
