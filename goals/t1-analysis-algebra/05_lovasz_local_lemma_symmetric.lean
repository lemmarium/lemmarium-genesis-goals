module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Data.Fintype.Fin
@[expose] public def GoalStatement : Prop :=
  ∀ (m n d : Nat) (w : Fin m → ℝ) (E : Fin n → Finset (Fin m))
    (dep : Fin n → Finset (Fin n)) (p : ℝ),
    (∀ x : Fin m, 0 ≤ w x) →
    Finset.univ.sum w = 1 →
    0 ≤ p →
    (∀ i : Fin n, (E i).sum w ≤ p) →
    (∀ i : Fin n, (dep i).card ≤ d) →
    (∀ (i : Fin n) (S : Finset (Fin n)),
      i ∉ S → Disjoint S (dep i) →
      let avoidS : Finset (Fin m) := Finset.univ.filter (fun x => ∀ j ∈ S, x ∉ E j)
      (E i ∩ avoidS).sum w = (E i).sum w * avoidS.sum w) →
    Real.exp 1 * p * ((d : ℝ) + 1) ≤ 1 →
    ∃ x : Fin m, 0 < w x ∧ ∀ i : Fin n, x ∉ E i
