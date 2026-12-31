module
public import Mathlib.NumberTheory.PrimeCounting
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat, 17 ≤ n → (n : ℝ) / Real.log (n : ℝ) < (Nat.primeCounting n : ℝ)
