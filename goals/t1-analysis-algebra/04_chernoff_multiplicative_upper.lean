module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Fin
open scoped Classical in
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (p : Fin n → ℝ) (δ : ℝ),
    (∀ i : Fin n, 0 ≤ p i ∧ p i ≤ 1) →
    0 < δ →
    let μ : ℝ := Finset.univ.sum p
    let prob : (Fin n → Bool) → ℝ :=
      fun ω => Finset.univ.prod (fun i : Fin n => if ω i then p i else 1 - p i)
    let count : (Fin n → Bool) → ℝ :=
      fun ω => Finset.univ.sum (fun i : Fin n => if ω i then (1 : ℝ) else 0)
    (Finset.univ.filter (fun ω : Fin n → Bool => (1 + δ) * μ ≤ count ω)).sum prob ≤
      (Real.exp δ / (1 + δ) ^ (1 + δ)) ^ μ
