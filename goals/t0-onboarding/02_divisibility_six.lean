module
@[expose] public def GoalStatement : Prop :=
  ∀ n : Nat, 6 ∣ n * (n + 1) * (2 * n + 1)
