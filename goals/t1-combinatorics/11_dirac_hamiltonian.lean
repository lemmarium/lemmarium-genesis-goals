module
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Fin
open scoped Classical in
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (G : SimpleGraph (Fin n)) (hn : 3 ≤ n),
    (∀ v : Fin n, n ≤ 2 * (Finset.univ.filter (fun u : Fin n => G.Adj v u)).card) →
    ∃ f : Fin n ≃ Fin n,
      ∀ i : Fin n, G.Adj (f i) (f ⟨(i.val + 1) % n, Nat.mod_lt _ (Nat.lt_of_lt_of_le (Nat.succ_pos 2) hn)⟩)
