module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.OrderOfElement
@[expose] public def GoalStatement : Prop :=
  ∀ a : Int, a ≠ -1 → (¬ ∃ k : Int, k ^ 2 = a) →
    ∀ N : Nat, ∃ p : Nat, N ≤ p ∧ Nat.Prime p ∧ orderOf (a : ZMod p) = p - 1
