module
public import Mathlib.NumberTheory.PrimeCounting
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Topology.Order.Basic
@[expose] public def GoalStatement : Prop :=
  Filter.Tendsto
    (fun n : Nat => (Nat.primeCounting n : ℝ) * Real.log (n : ℝ) / (n : ℝ))
    Filter.atTop
    (nhds 1)
