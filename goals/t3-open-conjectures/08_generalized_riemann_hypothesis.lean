module
public import Mathlib.NumberTheory.LSeries.DirichletContinuation
@[expose] public def GoalStatement : Prop :=
  ∀ (Q : Nat) [NeZero Q] (χ : DirichletCharacter ℂ Q) (s : ℂ),
    0 < s.re → s.re < 1 → DirichletCharacter.LFunction χ s = 0 → s.re = 1 / 2
