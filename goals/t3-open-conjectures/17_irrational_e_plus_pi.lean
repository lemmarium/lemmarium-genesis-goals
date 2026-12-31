module
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
@[expose] public def GoalStatement : Prop :=
  Irrational (Real.exp 1 + Real.pi)
