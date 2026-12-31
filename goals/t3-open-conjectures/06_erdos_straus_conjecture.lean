module
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat, 2 ≤ n →
    ∃ x y z : Nat,
      1 ≤ x ∧ 1 ≤ y ∧ 1 ≤ z ∧
      4 * x * y * z = n * (y * z + x * z + x * y)
