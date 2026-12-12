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
    obtain ⟨p, hp⟩ := Nat.nonempty_primeFactors.mpr hn
    have hpos : 0 < n.primeFactors.sup id :=
      lt_of_lt_of_le (Nat.prime_of_mem_primeFactors hp).pos (Finset.le_sup (f := id) hp)
    exact Nat.sub_lt (by omega) hpos
