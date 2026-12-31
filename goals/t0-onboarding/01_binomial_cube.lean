module
@[expose] public def GoalStatement : Prop :=
  ∀ a b : Int, (a + b) ^ 3 = a ^ 3 + 3 * a ^ 2 * b + 3 * a * b ^ 2 + b ^ 3
