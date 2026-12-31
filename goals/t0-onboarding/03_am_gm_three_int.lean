module
@[expose] public def GoalStatement : Prop :=
  ∀ a b c : Int, a ^ 2 + b ^ 2 + c ^ 2 ≥ a * b + b * c + c * a
