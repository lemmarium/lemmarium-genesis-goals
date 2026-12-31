module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
open scoped Classical in
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (H : Finset (Fin n → Bool)),
    1 ≤ n →
    2 ^ (n - 1) + 1 ≤ H.card →
    ∃ v ∈ H,
      Real.sqrt (n : ℝ) ≤
        ((H.filter (fun w => (Finset.univ.filter (fun i : Fin n => v i ≠ w i)).card = 1)).card : ℝ)
