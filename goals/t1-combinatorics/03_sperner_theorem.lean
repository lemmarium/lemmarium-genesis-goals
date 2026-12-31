module
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Finset.Card
@[expose] public def GoalStatement : Prop :=
  ∀ (n : Nat) (F : Finset (Finset (Fin n))),
    (∀ A ∈ F, ∀ B ∈ F, A ⊆ B → A = B) →
    F.card ≤ Nat.choose n (n / 2)
