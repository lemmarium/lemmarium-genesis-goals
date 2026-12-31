module
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Algebra.InfiniteSum.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
@[expose] public def GoalStatement : Prop :=
  Irrational (∑' n : Nat, (1 : ℝ) / ((n + 1 : ℝ) ^ 3))
