module
public import Mathlib.NumberTheory.LSeries.RiemannZeta
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
@[expose] public def GoalStatement : Prop :=
  (∀ s : ℂ, 0 < s.re → s.re < 1 → riemannZeta s = 0 → s.re = 1 / 2) →
  ∀ x : ℝ, (732 / 10 : ℝ) ≤ x →
    |Chebyshev.psi x - x| ≤ (1 / (8 * Real.pi)) * Real.sqrt x * (Real.log x) ^ 2
