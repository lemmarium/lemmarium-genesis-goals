module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Int.Interval
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.Deriv.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (a b : Int) (f : ℝ → ℝ), a ≤ b → ContDiff ℝ 1 f →
    (Finset.Ioc a b).sum (fun k => f (k : ℝ)) =
      (∫ t in (a : ℝ)..(b : ℝ), f t) +
      (1 / 2 : ℝ) * (f (b : ℝ) - f (a : ℝ)) +
      ∫ t in (a : ℝ)..(b : ℝ), (Int.fract t - (1 / 2 : ℝ)) * deriv f t
