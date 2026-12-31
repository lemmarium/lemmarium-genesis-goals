module
@[expose] public def GoalStatement : Prop :=
  ∀ x y a b : Nat,
    2 ≤ x → 2 ≤ y → 2 ≤ a → 2 ≤ b →
    x ^ a = y ^ b + 1 →
    x = 3 ∧ a = 2 ∧ y = 2 ∧ b = 3
