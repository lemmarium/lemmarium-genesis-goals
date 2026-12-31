module
public import Mathlib.Data.Nat.Prime.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ k : Nat, 1 ≤ k →
    ∃ a d : Nat, 1 ≤ d ∧ ∀ i : Nat, i < k → Nat.Prime (a + i * d)
