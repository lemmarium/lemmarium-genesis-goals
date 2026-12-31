module
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Fin
open scoped Classical in
@[expose] public def GoalStatement : Prop :=
  ∀ (n Δ : Nat) (G : SimpleGraph (Fin n)),
    3 ≤ Δ →
    G.Connected →
    (∀ v : Fin n, (Finset.univ.filter (fun u : Fin n => G.Adj v u)).card ≤ Δ) →
    (∃ u v : Fin n, u ≠ v ∧ ¬ G.Adj u v) →
    ∃ col : Fin n → Fin Δ, ∀ u v : Fin n, G.Adj u v → col u ≠ col v
