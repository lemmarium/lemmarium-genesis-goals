module
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Real.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (m n : Nat) (A B : Matrix (Fin m) (Fin n) ℝ),
    1 ≤ m → 1 ≤ n →
    ∃ (p : Fin m → ℝ) (q : Fin n → ℝ),
      (∀ i : Fin m, 0 ≤ p i) ∧ Finset.univ.sum p = 1 ∧
      (∀ j : Fin n, 0 ≤ q j) ∧ Finset.univ.sum q = 1 ∧
      (∀ i' : Fin m,
        Finset.univ.sum (fun j : Fin n => A i' j * q j) ≤
          Finset.univ.sum (fun i : Fin m => Finset.univ.sum (fun j : Fin n => p i * A i j * q j))) ∧
      (∀ j' : Fin n,
        Finset.univ.sum (fun i : Fin m => p i * B i j') ≤
          Finset.univ.sum (fun i : Fin m => Finset.univ.sum (fun j : Fin n => p i * B i j * q j)))
