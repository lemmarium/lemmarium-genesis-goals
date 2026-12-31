module
public import Mathlib.NumberTheory.Chebyshev
@[expose] public def GoalStatement : Prop :=
  ∀ x : ℝ, 101 ≤ x → (84 / 100 : ℝ) * x < Chebyshev.theta x
