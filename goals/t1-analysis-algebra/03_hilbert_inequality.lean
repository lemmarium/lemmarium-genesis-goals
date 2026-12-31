module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Data.Fintype.Fin
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (a b : Fin n → ℝ),
    |Finset.univ.sum (fun i : Fin n =>
        Finset.univ.sum (fun j : Fin n =>
          (a i * b j) / ((i.val + j.val + 1 : Nat) : ℝ)))| ≤
      Real.pi *
        Real.sqrt (Finset.univ.sum (fun i : Fin n => (a i) ^ 2)) *
        Real.sqrt (Finset.univ.sum (fun j : Fin n => (b j) ^ 2))
