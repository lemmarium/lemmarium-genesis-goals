module
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.RingTheory.Algebraic.Basic
@[expose] public def GoalStatement : Prop :=
  Transcendental ℚ Real.pi
