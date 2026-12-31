module
public import Mathlib.NumberTheory.LSeries.RiemannZeta
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Harmonic.Defs
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
@[expose] public def GoalStatement : Prop :=
  (∀ s : ℂ, 0 < s.re → s.re < 1 → riemannZeta s = 0 → s.re = 1 / 2) ↔
  (∀ n : Nat, 1 ≤ n →
    let H : ℝ := (harmonic n : ℝ)
    (ArithmeticFunction.sigma 1 n : ℝ) ≤ H + Real.exp H * Real.log H)
