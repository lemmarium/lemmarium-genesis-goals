module
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Topology.Defs.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)),
    Continuous f →
    (∀ x : EuclideanSpace ℝ (Fin n), ‖x‖ ≤ 1 → ‖f x‖ ≤ 1) →
    ∃ x : EuclideanSpace ℝ (Fin n), ‖x‖ ≤ 1 ∧ f x = x
