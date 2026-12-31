module
public import Mathlib.NumberTheory.DirichletCharacter.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.Complex.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (q : Nat) [NeZero q] (χ : DirichletCharacter ℂ q) (M N : Nat),
    3 ≤ q → χ ≠ 1 →
    ‖(Finset.Ioc M (M + N)).sum (fun n => χ (n : ZMod q))‖ ≤
      6 * Real.sqrt (q : ℝ) * Real.log (q : ℝ)
