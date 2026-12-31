module
public import Mathlib.Data.Nat.Prime.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ k N : Nat, 1 ≤ k →
    ∃ p : Nat, N ≤ p ∧ Nat.Prime p ∧ Nat.Prime (p + 2 * k) ∧
      ∀ q : Nat, p < q → q < p + 2 * k → ¬ Nat.Prime q
