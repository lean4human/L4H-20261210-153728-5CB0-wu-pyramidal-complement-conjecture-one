import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Nth

private def wuPyramidal (k m : Nat) : Nat :=
  (k - 2) * Nat.choose (m + 1) 3 + Nat.choose (m + 1) 2

private def wuPyramidalComplement (k x : Nat) : Prop :=
  0 < x ∧ ∀ m, 0 < m → wuPyramidal k m ≠ x

private def wuPyramidalUpperThreshold (k h : Nat) : Nat :=
  (k - 2) * h ^ 3 + 3 * (k - 1) * h ^ 2 + (2 * k - 1) * h + 6

private def wuPyramidalLowerThreshold (k h : Nat) : Nat :=
  h * (h - 1) * (h * (k - 2) + k + 1)

private def wuPyramidalBranch (upper lower middle : Option Bool) (k n h : Nat) : Option Bool :=
  if wuPyramidalUpperThreshold k h ≤ 6 * n then upper
  else if 6 * n ≤ wuPyramidalLowerThreshold k h then lower
  else middle

private def wuPyramidalEvaluate (branch : Option Bool) (n h : Nat) : Nat :=
  match branch with
  | some true => n + h + 1
  | some false => n + h - 1
  | none => n + h

def wishpool_target_prop : Prop :=
  ∀ (k n : Nat), 9 ≤ k → 1 ≤ n →
    Nat.nth (wuPyramidalComplement k) (n - 1) =
      let h := Nat.floor
        ((((6 * n : Nat) : Real) / ((k - 2 : Nat) : Real)) ^ ((3 : Real)⁻¹))
      wuPyramidalEvaluate (wuPyramidalBranch (some true) (some false) none k n h) n h
