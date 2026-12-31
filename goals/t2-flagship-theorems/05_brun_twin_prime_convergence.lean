module
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
@[expose] public def GoalStatement : Prop :=
  Summable (fun p : Nat => if Nat.Prime p ∧ Nat.Prime (p + 2) then (1 : ℝ) / (p : ℝ) else 0)
