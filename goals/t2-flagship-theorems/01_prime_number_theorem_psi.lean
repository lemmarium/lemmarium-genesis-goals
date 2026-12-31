module
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.Topology.Order.Basic
@[expose] public def GoalStatement : Prop :=
  Filter.Tendsto (fun x : ℝ => Chebyshev.psi x / x) Filter.atTop (nhds 1)
