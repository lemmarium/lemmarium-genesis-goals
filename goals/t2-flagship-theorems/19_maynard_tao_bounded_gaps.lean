module
public import Mathlib.Data.Nat.Prime.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ N : Nat, ∃ p q : Nat,
    N ≤ p ∧ Nat.Prime p ∧ Nat.Prime q ∧ p < q ∧ q ≤ p + 246
