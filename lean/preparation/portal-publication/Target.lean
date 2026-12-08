import Mathlib

open scoped BigOperators

def HooshmandPowerSet (k : ℕ) : Set ℤ :=
  Set.range (fun a : ℕ => (a : ℤ) ^ k)

def HooshmandBalancedPowerSums (k r : ℕ) : Set ℤ :=
  {z | ∃ (a b : Fin r → ℕ),
    (∑ i, (a i : ℤ) ^ k) - (∑ i, (b i : ℤ) ^ k) = z}

def HooshmandDyadicPowerSums (k : ℕ) : ℕ → Set ℤ
  | 0 => HooshmandPowerSet k
  | n + 1 => HooshmandBalancedPowerSums k (2 ^ n)

def HooshmandExactPowerLength (k n : ℕ) : Prop :=
  0 < n ∧
    (∀ z : ℤ, z ∈ HooshmandDyadicPowerSums k n) ∧
    ∃ z : ℤ, z ∉ HooshmandDyadicPowerSums k (n - 1)

/-- Return the exact length for each positive exponent. -/
def wishpool_target_prop : Prop :=
  ∃ length : ℕ → ℕ, Computable length ∧
    ∀ k : ℕ, 0 < k → HooshmandExactPowerLength k (length k)
