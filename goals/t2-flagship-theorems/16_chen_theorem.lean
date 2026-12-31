module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Algebra.Ring.Parity
@[expose] public def GoalStatement : Prop :=
  ∃ N₀ : Nat, ∀ n : Nat, N₀ ≤ n → Even n →
    ∃ p q : Nat,
      Nat.Prime p ∧ p + q = n ∧
      (Nat.Prime q ∨ ∃ r s : Nat, Nat.Prime r ∧ Nat.Prime s ∧ q = r * s)
