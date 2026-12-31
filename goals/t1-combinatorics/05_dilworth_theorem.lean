module
public import Mathlib.Data.Finset.Card
@[expose] public def GoalStatement : Prop :=
  ∀ (n w : Nat) (po : PartialOrder (Fin n)),
    (∀ A : Finset (Fin n),
      (∀ x ∈ A, ∀ y ∈ A, po.le x y → x = y) → A.card ≤ w) →
    ∃ col : Fin n → Fin w,
      ∀ x y : Fin n, col x = col y → po.le x y ∨ po.le y x
