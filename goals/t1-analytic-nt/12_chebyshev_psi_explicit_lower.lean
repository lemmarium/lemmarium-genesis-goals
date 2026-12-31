module
public import Mathlib.NumberTheory.Chebyshev
@[expose] public def GoalStatement : Prop :=
  ∀ x : ℝ, 29 ≤ x → (88 / 100 : ℝ) * x < Chebyshev.psi x
