module
public import Mathlib.NumberTheory.LSeries.RiemannZeta
@[expose] public def GoalStatement : Prop :=
  ∀ s : ℂ, 0 < s.re → s.re < 1 → riemannZeta s = 0 → s.re = 1 / 2
