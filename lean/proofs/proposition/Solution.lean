import Target
import Erdos341

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro claim
  let a : ℕ → ℤ := fun n => (Erdos341.enumeration n : ℤ)
  have ha : StrictMono a := by
    intro i j hij
    change (Erdos341.enumeration i : ℤ) < (Erdos341.enumeration j : ℤ)
    exact_mod_cast Erdos341.enumeration_strictMono hij
  have greedy : ∃ k : ℕ, ∀ n : ℕ, k ≤ n →
      IsLeast {x : ℤ | a n < x ∧
        (∀ i j : ℕ, i ≤ n → j ≤ n → x ≠ a i + a j)} (a (n + 1)) := by
    refine ⟨97, fun n hn => ?_⟩
    have hindex (j : ℕ) : j ≤ Erdos341.enumeration j := by
      induction j with
      | zero => exact Nat.zero_le _
      | succ j ih =>
        have hstep := Erdos341.enumeration_strictMono (Nat.lt_succ_self j)
        exact Nat.succ_le_of_lt (lt_of_le_of_lt ih hstep)
    obtain ⟨_, hnoSum, hgap⟩ := Erdos341.enumeration_least_greedy_step n (hn.trans (hindex n))
    refine ⟨⟨ha (Nat.lt_succ_self n), ?_⟩, ?_⟩
    · intro i j hi hj heq
      apply hnoSum
      exact ⟨i, hi, j, hj, by
        change (Erdos341.enumeration (n + 1) : ℤ) =
          (Erdos341.enumeration i : ℤ) + (Erdos341.enumeration j : ℤ) at heq
        exact_mod_cast heq.symm⟩
    · intro x hx
      by_contra! hxNext
      have above : a n < x := hx.1
      have nonneg : 0 ≤ x := le_trans (Int.natCast_nonneg _) above.le
      have hxNat : (x.toNat : ℤ) = x := Int.toNat_of_nonneg nonneg
      obtain ⟨i, hi, j, hj, hij⟩ := hgap x.toNat
        (by exact_mod_cast (show (Erdos341.enumeration n : ℤ) < (x.toNat : ℤ) by simpa only [hxNat] using above))
        (by exact_mod_cast (show (x.toNat : ℤ) < (Erdos341.enumeration (n + 1) : ℤ) by simpa only [hxNat] using hxNext))
      apply hx.2 i j hi hj
      change x = (Erdos341.enumeration i : ℤ) + (Erdos341.enumeration j : ℤ)
      rw [← hxNat]
      exact_mod_cast hij.symm
  obtain ⟨M, p, hp, hperiod⟩ := claim a ha greedy
  apply Erdos341.gap_not_eventuallyPeriodic
  refine ⟨M, p, hp, fun n hn => ?_⟩
  have h := hperiod n hn
  change (Erdos341.enumeration (n + p + 1) : ℤ) - Erdos341.enumeration (n + p) =
    (Erdos341.enumeration (n + 1) : ℤ) - Erdos341.enumeration n at h
  change Erdos341.enumeration (n + p + 1) - Erdos341.enumeration (n + p) =
    Erdos341.enumeration (n + 1) - Erdos341.enumeration n
  have hleft := (Erdos341.enumeration_strictMono (Nat.lt_succ_self (n + p))).le
  have hright := (Erdos341.enumeration_strictMono (Nat.lt_succ_self n)).le
  rw [← Nat.cast_sub hleft, ← Nat.cast_sub hright] at h
  exact Int.ofNat.inj h
