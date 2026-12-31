module
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Complex.Basic
public import Mathlib.Analysis.Complex.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (A : Matrix (Fin n) (Fin n) ℝ),
    1 ≤ n →
    (∀ i j : Fin n, 0 < A i j) →
    ∃ (lam : ℝ) (v : Fin n → ℝ),
      0 < lam ∧
      (∀ i : Fin n, 0 < v i) ∧
      Matrix.mulVec A v = lam • v ∧
      ∀ (μ : ℂ) (w : Fin n → ℂ),
        w ≠ 0 →
        Matrix.mulVec (A.map Complex.ofReal) w = μ • w →
        ‖μ‖ ≤ lam
