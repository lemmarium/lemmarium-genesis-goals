module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Nth
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ k : Nat, ((k + 1 : Nat) : ℝ) * Real.log ((k + 1 : Nat) : ℝ) < (Nat.nth Nat.Prime k : ℝ)
