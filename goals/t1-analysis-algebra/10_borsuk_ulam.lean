module
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Topology.Defs.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (f : EuclideanSpace ℝ (Fin (n + 1)) → EuclideanSpace ℝ (Fin n)),
    1 ≤ n →
    Continuous f →
    ∃ x : EuclideanSpace ℝ (Fin (n + 1)), ‖x‖ = 1 ∧ f x = f (-x)
