module
public import Mathlib.Data.Finset.Card
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
@[expose] public def GoalStatement : Prop :=
  ∀ (N : Nat) (A : Finset Nat),
    1 ≤ N →
    (∀ a ∈ A, 1 ≤ a ∧ a ≤ N) →
    (∀ a ∈ A, ∀ b ∈ A, ∀ c ∈ A, ∀ d ∈ A,
      a + b = c + d → (a = c ∧ b = d) ∨ (a = d ∧ b = c)) →
    (A.card : ℝ) ≤ (N : ℝ) ^ ((1 : ℝ) / 2) + (N : ℝ) ^ ((1 : ℝ) / 4) + 1
