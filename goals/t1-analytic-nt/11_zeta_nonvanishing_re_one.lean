module
public import Mathlib.NumberTheory.LSeries.RiemannZeta
@[expose] public def GoalStatement : Prop :=
  ∀ t : ℝ, t ≠ 0 → riemannZeta (1 + (t : ℂ) * Complex.I) ≠ 0
