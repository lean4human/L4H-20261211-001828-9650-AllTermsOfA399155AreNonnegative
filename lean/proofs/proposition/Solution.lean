import Target

private theorem largest_steps_bound (n : ℕ) :
    2 * wishpool_target_prop.stepsLargest n ≤ n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < 2
    · rw [wishpool_target_prop.stepsLargest, dif_pos hn]
      omega
    have hfac : 2 ≤ wishpool_target_prop.GreatestPrimeFactor n := by
      obtain ⟨p, hp⟩ := Nat.nonempty_primeFactors.mpr (by omega : 1 < n)
      have hprime := Nat.prime_of_mem_primeFactors hp
      have htwo := hprime.two_le
      have hle : p ≤ wishpool_target_prop.GreatestPrimeFactor n :=
        Finset.le_sup (f := id) hp
      omega
    have hlt : n - wishpool_target_prop.GreatestPrimeFactor n < n :=
      Nat.sub_lt (by omega) (by omega)
    have htail := ih _ hlt
    rw [wishpool_target_prop.stepsLargest, dif_neg hn]
    omega

private theorem smallest_steps_even (n : ℕ) (he : 2 ∣ n) :
    wishpool_target_prop.stepsSmallest n = n / 2 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n < 2
    · rw [wishpool_target_prop.stepsSmallest, dif_pos hn]
      omega
    have hmin : n.minFac = 2 := (Nat.minFac_eq_two_iff n).mpr he
    have hsub : 2 ∣ n - 2 := Nat.dvd_sub he (dvd_refl _)
    rw [wishpool_target_prop.stepsSmallest, dif_neg hn, hmin,
      ih (n - 2) (by omega) hsub]
    omega

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  by_cases he : 2 ∣ n
  · have hs := smallest_steps_even n he
    have hl := largest_steps_bound n
    change 0 ≤ (wishpool_target_prop.stepsSmallest n : ℤ) -
      (wishpool_target_prop.stepsLargest n : ℤ)
    omega
  · have hp := Nat.minFac_prime (by omega : n ≠ 1)
    have hne : n.minFac ≠ 2 := by
      intro h
      exact he ((Nat.minFac_eq_two_iff n).mp h)
    have hodd := hp.eq_two_or_odd.resolve_left hne
    have hmin_le : n.minFac ≤ n := Nat.minFac_le (by omega)
    have hrem_even : 2 ∣ n - n.minFac := by omega
    have hs : wishpool_target_prop.stepsSmallest n =
        (n - n.minFac) / 2 + 1 := by
      rw [wishpool_target_prop.stepsSmallest, dif_neg (by omega),
        smallest_steps_even _ hrem_even]
    have hmem : wishpool_target_prop.GreatestPrimeFactor n ∈ n.primeFactors := by
      simpa [wishpool_target_prop.GreatestPrimeFactor] using
        Finset.sup_mem_of_nonempty (f := id)
          (Nat.nonempty_primeFactors.mpr (by omega : 1 < n))
    have hprime := Nat.prime_of_mem_primeFactors hmem
    have hleast : n.minFac ≤ wishpool_target_prop.GreatestPrimeFactor n :=
      Nat.minFac_le_of_dvd hprime.two_le (Nat.dvd_of_mem_primeFactors hmem)
    have htail := largest_steps_bound (n - wishpool_target_prop.GreatestPrimeFactor n)
    have hg : wishpool_target_prop.stepsLargest n =
        wishpool_target_prop.stepsLargest
          (n - wishpool_target_prop.GreatestPrimeFactor n) + 1 := by
      rw [wishpool_target_prop.stepsLargest, dif_neg (by omega)]
    change 0 ≤ (wishpool_target_prop.stepsSmallest n : ℤ) -
      (wishpool_target_prop.stepsLargest n : ℤ)
    omega
