module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.NumberTheory.Harmonic.EulerMascheroni
public import Mathlib.Topology.Order.Basic
@[expose] public def GoalStatement : Prop :=
  Filter.Tendsto
    (fun N : Nat =>
      Real.log (N : ℝ) *
        ((Finset.Icc 1 N).filter Nat.Prime).prod (fun p => 1 - (1 : ℝ) / (p : ℝ)))
    Filter.atTop
    (nhds (Real.exp (-Real.eulerMascheroniConstant)))
