module
@[expose] public def GoalStatement : Prop :=
  ∀ r k : Nat, 1 ≤ r → 1 ≤ k →
    ∃ N : Nat,
      ∀ col : Fin N → Fin r,
        ∃ (c : Fin r) (a d : Nat), 1 ≤ d ∧
          ∀ i : Fin k, ∃ h : a + i.val * d < N, col ⟨a + i.val * d, h⟩ = c
