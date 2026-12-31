module
public import Mathlib.NumberTheory.Divisors
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
@[expose] public def GoalStatement : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧ ∀ n : Nat, 1 ≤ n →
    ((Nat.divisors n).card : ℝ) ≤ C * (n : ℝ) ^ ε
