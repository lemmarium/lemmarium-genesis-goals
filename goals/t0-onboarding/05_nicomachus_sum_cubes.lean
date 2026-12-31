module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat, 4 * (Finset.range (n + 1)).sum (fun k => k ^ 3) = n ^ 2 * (n + 1) ^ 2
