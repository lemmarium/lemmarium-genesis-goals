module
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat,
    (∃ x y z : Nat, x ^ 2 + y ^ 2 + z ^ 2 = n) ↔
    ¬ ∃ a b : Nat, n = 4 ^ a * (8 * b + 7)
