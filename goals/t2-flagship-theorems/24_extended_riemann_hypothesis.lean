module
public import Mathlib.NumberTheory.NumberField.DedekindZeta
@[expose] public def GoalStatement : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (s : ℂ),
    0 < s.re → s.re < 1 → NumberField.dedekindZeta K s = 0 → s.re = 1 / 2
