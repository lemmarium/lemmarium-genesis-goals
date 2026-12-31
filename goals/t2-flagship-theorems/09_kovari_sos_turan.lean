module
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Fintype.Fin
open scoped Classical in
@[expose] public def GoalStatement : Prop :=
  ∀ (s t n : Nat) (G : SimpleGraph (Fin n)),
    1 ≤ s → s ≤ t →
    (∀ A B : Finset (Fin n), Disjoint A B → A.card = s → B.card = t →
      ∃ u ∈ A, ∃ v ∈ B, ¬ G.Adj u v) →
    ((Finset.univ.filter (fun p : Fin n × Fin n => G.Adj p.1 p.2)).card : ℝ) ≤
      ((t - 1 : Nat) : ℝ) ^ ((1 : ℝ) / (s : ℝ)) * (n : ℝ) ^ (2 - (1 : ℝ) / (s : ℝ)) +
      ((s - 1 : Nat) : ℝ) * (n : ℝ)
