module
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Data.Finset.Card
@[expose] public def GoalStatement : Prop :=
  ∀ S : Finset (EuclideanSpace ℝ (Fin 2)),
    (¬ ∃ a b : EuclideanSpace ℝ (Fin 2),
      ∀ x ∈ S, ∃ t : ℝ, x = (1 - t) • a + t • b) →
    ∃ p ∈ S, ∃ q ∈ S, p ≠ q ∧
      ∀ r ∈ S, (∃ t : ℝ, r = (1 - t) • p + t • q) → r = p ∨ r = q
