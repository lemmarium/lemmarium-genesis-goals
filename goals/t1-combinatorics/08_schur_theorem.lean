module
@[expose] public def GoalStatement : Prop :=
  ∀ r : Nat, 1 ≤ r →
    ∃ N : Nat, 1 ≤ N ∧
      ∀ col : Fin N → Fin r,
        ∃ x y z : Fin N,
          (x.val + 1) + (y.val + 1) = z.val + 1 ∧
          col x = col y ∧ col y = col z
