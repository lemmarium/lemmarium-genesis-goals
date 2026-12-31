module
public import Mathlib.NumberTheory.LSeries.DirichletContinuation
public import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
public import Mathlib.Data.Nat.Totient
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
@[expose] public def GoalStatement : Prop :=
  (∀ (Q : Nat) [NeZero Q] (χ : DirichletCharacter ℂ Q) (s : ℂ),
    0 < s.re → s.re < 1 → DirichletCharacter.LFunction χ s = 0 → s.re = 1 / 2) →
  ∃ C : ℝ, 0 < C ∧
    ∀ (q a : Nat) (x : ℝ), 1 ≤ q → Nat.Coprime a q → 2 ≤ x →
      |((Finset.Icc 1 (Nat.floor x)).filter (fun n => n % q = a % q)).sum
          (fun n => ArithmeticFunction.vonMangoldt n) - x / (Nat.totient q : ℝ)| ≤
        C * Real.sqrt x * (Real.log ((q : ℝ) * x)) ^ 2
