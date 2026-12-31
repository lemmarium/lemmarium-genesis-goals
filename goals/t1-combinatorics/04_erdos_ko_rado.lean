module
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Finset.Card
@[expose] public def GoalStatement : Prop :=
  ∀ (n k : Nat) (F : Finset (Finset (Fin n))),
    1 ≤ k → 2 * k ≤ n →
    (∀ A ∈ F, A.card = k) →
    (∀ A ∈ F, ∀ B ∈ F, (A ∩ B).Nonempty) →
    F.card ≤ Nat.choose (n - 1) (k - 1)
