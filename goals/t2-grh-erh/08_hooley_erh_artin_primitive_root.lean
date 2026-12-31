module
public import Mathlib.NumberTheory.NumberField.DedekindZeta
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.OrderOfElement
@[expose] public def GoalStatement : Prop :=
  (∀ (K : Type) [Field K] [NumberField K] (s : ℂ),
    0 < s.re → s.re < 1 → NumberField.dedekindZeta K s = 0 → s.re = 1 / 2) →
  ∀ a : Int, a ≠ -1 → (¬ ∃ k : Int, k ^ 2 = a) →
    ∀ N : Nat, ∃ p : Nat, N ≤ p ∧ Nat.Prime p ∧ orderOf (a : ZMod p) = p - 1
