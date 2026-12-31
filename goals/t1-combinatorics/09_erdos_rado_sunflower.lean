module
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Nat.Factorial.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (k r : Nat) (F : Finset (Finset Nat)),
    1 ≤ k → 2 ≤ r →
    (∀ A ∈ F, A.card = k) →
    Nat.factorial k * (r - 1) ^ k < F.card →
    ∃ (S : Finset (Finset Nat)) (C : Finset Nat),
      S ⊆ F ∧ S.card = r ∧
      ∀ A ∈ S, ∀ B ∈ S, A ≠ B → A ∩ B = C
