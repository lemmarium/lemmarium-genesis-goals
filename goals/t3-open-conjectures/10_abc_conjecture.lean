module
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
@[expose] public def GoalStatement : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ K : ℝ, 0 < K ∧
      ∀ a b c : Nat, 1 ≤ a → 1 ≤ b → 1 ≤ c →
        Nat.Coprime a b → a + b = c →
        (c : ℝ) ≤ K * (((a * b * c).primeFactors.prod id : Nat) : ℝ) ^ (1 + ε)
