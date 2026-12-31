module
public import Mathlib.NumberTheory.PrimeCounting
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat, 2 ≤ n →
    (Nat.primeCounting n : ℝ) < (125506 / 100000 : ℝ) * ((n : ℝ) / Real.log (n : ℝ))
