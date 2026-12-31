module
public import Mathlib.NumberTheory.Chebyshev
@[expose] public def GoalStatement : Prop :=
  ∀ x : ℝ, 0 < x → Chebyshev.theta x < (101624 / 100000 : ℝ) * x
