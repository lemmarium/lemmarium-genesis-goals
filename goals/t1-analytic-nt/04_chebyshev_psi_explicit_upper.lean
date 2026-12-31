module
public import Mathlib.NumberTheory.Chebyshev
@[expose] public def GoalStatement : Prop :=
  ∀ x : ℝ, 0 < x → Chebyshev.psi x < (103883 / 100000 : ℝ) * x
