import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.SetTheory.Cardinal.Finite

open scoped BigOperators

/-- Italian domination on a labelled simple cycle with at least three vertices. -/
def ShaoZhaoItalianCycle.isItalian {n : ℕ} (f : Fin n → Fin 3) : Prop :=
  ∀ i, f i = 0 → 2 ≤ (f ((finRotate n).symm i)).val + (f (finRotate n i)).val

/-- Count labelled Italian dominating functions of total weight `k`. -/
noncomputable def ShaoZhaoItalianCycle.coefficient (n k : ℕ) : ℕ :=
  Nat.card {f : Fin n → Fin 3 //
    ShaoZhaoItalianCycle.isItalian f ∧ (∑ i : Fin n, (f i).val) = k}

/-- Ordinary binomial coefficients extended by zero to negative indices. -/
def ShaoZhaoItalianCycle.binom (u v : ℤ) : ℚ :=
  if 0 ≤ u ∧ 0 ≤ v then (Nat.choose u.toNat v.toNat : ℚ) else 0

/-- The contribution from deficit words without a zero. -/
def ShaoZhaoItalianCycle.zeroFree (n j : ℕ) : ℚ :=
  let r : ℤ := (j : ℤ) - (n : ℤ)
  let s : ℤ := 2 * (n : ℤ) - (j : ℤ)
  if 0 ≤ r ∧ 2 * r ≤ (n : ℤ) ∧ 0 < s then
    (n : ℚ) / (s : ℚ) * ShaoZhaoItalianCycle.binom s r
  else 0

/-- The labelled shifts of repetitions of the deficit block `022`. -/
def ShaoZhaoItalianCycle.allExceptional (n j : ℕ) : ℚ :=
  if n % 3 = 0 ∧ 3 * j = 4 * n then 3 else 0

/-- The contribution with at least one ordinary gap, `b` gaps of type `22`,
and `a` twos in the ordinary gaps. -/
def ShaoZhaoItalianCycle.gapTerm (n j a b : ℕ) : ℚ :=
  let c : ℤ := (j : ℤ) - 2 * (a : ℤ) - 4 * (b : ℤ)
  let t : ℤ := (n : ℤ) - (j : ℤ) + (a : ℤ) + (b : ℤ)
  let m : ℤ := t + (b : ℤ)
  if 0 ≤ c ∧ 1 ≤ t then
    (n : ℚ) / (m : ℚ) * ShaoZhaoItalianCycle.binom m (b : ℤ) *
      ShaoZhaoItalianCycle.binom (c + t - 1) c * ShaoZhaoItalianCycle.binom (c + t) (a : ℤ)
  else 0

/-- The finite binomial sum from TrureTuring's CycleDeficit formalization. -/
def ShaoZhaoItalianCycle.closedForm (n j : ℕ) : ℚ :=
  ShaoZhaoItalianCycle.zeroFree n j + ShaoZhaoItalianCycle.allExceptional n j +
    ∑ b ∈ Finset.range (j + 1), ∑ a ∈ Finset.range (j + 1), ShaoZhaoItalianCycle.gapTerm n j a b

/-- Shao and Zhao, arXiv:2610.00108v1, §9, fourth direction. -/
def wishpool_target_prop : Prop :=
  ∀ (n j : ℕ), 3 ≤ n → j ≤ 2 * n →
    (ShaoZhaoItalianCycle.coefficient n (2 * n - j) : ℚ) =
      ShaoZhaoItalianCycle.closedForm n j
