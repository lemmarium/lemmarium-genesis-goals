module
public import Mathlib.Data.Nat.Prime.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ A B C x y z : Nat,
    1 ≤ A → 1 ≤ B → 1 ≤ C →
    3 ≤ x → 3 ≤ y → 3 ≤ z →
    A ^ x + B ^ y = C ^ z →
    ∃ p : Nat, Nat.Prime p ∧ p ∣ A ∧ p ∣ B ∧ p ∣ C
