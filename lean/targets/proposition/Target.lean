import Mathlib

def wishpool_target_prop : Prop := (
∀ (a : ℕ → ℤ), StrictMono a →
  (∃ k : ℕ, ∀ n : ℕ, k ≤ n →
    IsLeast {x : ℤ | a n < x ∧
      (∀ i j : ℕ, i ≤ n → j ≤ n → x ≠ a i + a j)} (a (n + 1))) →
  ∃ M p : ℕ, 0 < p ∧ ∀ m : ℕ, M ≤ m →
    a (m + p + 1) - a (m + p) = a (m + 1) - a m
)
