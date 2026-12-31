module
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Finset.Card
@[expose] public def GoalStatement : Prop :=
  ∀ (N : Nat) (A : Finset Nat),
    1 ≤ A.card →
    (∀ a ∈ A, 1 ≤ a ∧ a ≤ N) →
    (∀ S : Finset Nat, S ⊆ A → ∀ T : Finset Nat, T ⊆ A → S.sum id = T.sum id → S = T) →
    2 ^ (2 * A.card) ≤ 4 * A.card * N ^ 2
