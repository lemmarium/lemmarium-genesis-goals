module
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Sym.Sym2
open scoped Classical in
@[expose] public def GoalStatement : Prop :=
  ∀ (n Δ : Nat) (G : SimpleGraph (Fin n)),
    (∀ v : Fin n, (Finset.univ.filter (fun u : Fin n => G.Adj v u)).card ≤ Δ) →
    ∃ c : Sym2 (Fin n) → Fin (Δ + 1),
      ∀ u v w : Fin n, G.Adj u v → G.Adj u w → v ≠ w → c s(u, v) ≠ c s(u, w)
