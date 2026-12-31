module
public import Mathlib.Analysis.Convex.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Real.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (d m : Nat) (C : Fin m → Set (Fin d → ℝ)),
    d + 1 ≤ m →
    (∀ i : Fin m, Convex ℝ (C i)) →
    (∀ S : Finset (Fin m), S.card ≤ d + 1 → ∃ x : Fin d → ℝ, ∀ i ∈ S, x ∈ C i) →
    ∃ x : Fin d → ℝ, ∀ i : Fin m, x ∈ C i
