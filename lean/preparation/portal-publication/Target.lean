import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → 0 ≤ (stepsSmallest n : ℤ) - (stepsLargest n : ℤ)
where
  GreatestPrimeFactor (n : ℕ) : ℕ := n.primeFactors.sup id

  stepsSmallest (n : ℕ) : ℕ :=
    if h : n < 2 then 0 else stepsSmallest (n - n.minFac) + 1
  termination_by n
  decreasing_by
    exact Nat.sub_lt (by omega) (Nat.minFac_pos n)

  stepsLargest (n : ℕ) : ℕ :=
    if h : n < 2 then 0 else stepsLargest (n - GreatestPrimeFactor n) + 1
  termination_by n
  decreasing_by
    have hn : 1 < n := by omega
    have hm : GreatestPrimeFactor n ∈ n.primeFactors :=
      Finset.sup_mem_of_nonempty (f := id) (Nat.nonempty_primeFactors.mpr hn)
    exact Nat.sub_lt (by omega) (Nat.prime_of_mem_primeFactors hm).pos
