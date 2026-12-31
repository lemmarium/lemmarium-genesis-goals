module
@[expose] public def GoalStatement : Prop :=
  ∀ a b c d : Int, (a * c + b * d) ^ 2 ≤ (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2)
