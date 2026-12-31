module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Data.Fintype.Fin
@[expose] public def GoalStatement : Prop :=
  ∀ (M : Int) (N Q : Nat) (a : Fin N → ℂ),
    1 ≤ N → 1 ≤ Q →
    (Finset.Icc 1 Q).sum (fun q =>
      ((Finset.Icc 1 q).filter (fun r => Nat.Coprime r q)).sum (fun r =>
        ‖Finset.univ.sum (fun n : Fin N =>
          a n * Complex.exp
            (2 * Real.pi * Complex.I * (((M + (n.val : Int) : Int) : ℂ) * (r : ℂ) / (q : ℂ))))‖ ^ 2)) ≤
      (((N - 1 : Nat) : ℝ) + (Q : ℝ) ^ 2) *
        Finset.univ.sum (fun n : Fin N => ‖a n‖ ^ 2)
