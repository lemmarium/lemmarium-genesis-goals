module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Topology.Order.Basic
@[expose] public def GoalStatement : Prop :=
  ∃ M : ℝ,
    Filter.Tendsto
      (fun N : Nat =>
        ((Finset.Icc 1 N).filter Nat.Prime).sum (fun p => (1 : ℝ) / (p : ℝ)) -
          Real.log (Real.log (N : ℝ)))
      Filter.atTop
      (nhds M)
