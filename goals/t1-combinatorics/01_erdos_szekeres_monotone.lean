module
public import Mathlib.Data.Real.Basic
public import Mathlib.Order.Fin.Basic
@[expose] public def GoalStatement : Prop :=
  ∀ (r s : Nat) (f : Fin (r * s + 1) → ℝ),
    (∃ g : Fin (r + 1) → Fin (r * s + 1),
      StrictMono g ∧ ∀ i j : Fin (r + 1), i < j → f (g i) ≤ f (g j)) ∨
    (∃ h : Fin (s + 1) → Fin (r * s + 1),
      StrictMono h ∧ ∀ i j : Fin (s + 1), i < j → f (h j) ≤ f (h i))
