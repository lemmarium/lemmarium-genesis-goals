module
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.Deriv.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ f : ℝ → ℝ,
    ContDiff ℝ 1 f →
    (∀ t : ℝ, f (t + 2 * Real.pi) = f t) →
    (∫ t in (0 : ℝ)..(2 * Real.pi), f t) = 0 →
    (∫ t in (0 : ℝ)..(2 * Real.pi), (f t) ^ 2) ≤
      ∫ t in (0 : ℝ)..(2 * Real.pi), (deriv f t) ^ 2
