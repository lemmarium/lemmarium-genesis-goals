module
public import Mathlib.Logic.Function.Iterate
@[expose] public def GoalStatement : Prop :=
  let step : Nat → Nat := fun n => if n % 2 = 0 then n / 2 else 3 * n + 1
  ∀ n : Nat, 1 ≤ n → ∃ k : Nat, step^[k] n = 1
