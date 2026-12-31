module
@[expose] public def GoalStatement : Prop :=
  ∀ x y n : Nat, 1 ≤ x → 2 ≤ n → x ^ 2 + 1 ≠ y ^ n
