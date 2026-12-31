module
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Data.Finset.Card
public import Mathlib.Topology.Order.Basic
open scoped Classical in
@[expose] public def GoalStatement : Prop :=
  ∀ α a b : ℝ,
    Irrational α → 0 ≤ a → a ≤ b → b ≤ 1 →
    Filter.Tendsto
      (fun N : Nat =>
        (((Finset.range N).filter (fun k : Nat =>
          a ≤ Int.fract ((k : ℝ) * α) ∧ Int.fract ((k : ℝ) * α) ≤ b)).card : ℝ) / (N : ℝ))
      Filter.atTop
      (nhds (b - a))
