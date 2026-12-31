module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (a : Fin n → ℝ),
    (1 / Real.sqrt 2) * Real.sqrt (Finset.univ.sum (fun i : Fin n => (a i) ^ 2)) ≤
      ((1 : ℝ) / (2 : ℝ) ^ n) *
        Finset.univ.sum (fun ε : Fin n → Bool =>
          |Finset.univ.sum (fun i : Fin n => a i * if ε i then (1 : ℝ) else -1)|)
