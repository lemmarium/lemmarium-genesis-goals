module
public import Mathlib.NumberTheory.LSeries.RiemannZeta
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
@[expose] public def GoalStatement : Prop :=
  (∀ s : ℂ, 0 < s.re → s.re < 1 → riemannZeta s = 0 → s.re = 1 / 2) →
  ∃ C : ℝ, 0 < C ∧ ∀ x : ℝ, 2 ≤ x →
    |Chebyshev.psi x - x| ≤ C * Real.sqrt x * (Real.log x) ^ 2
