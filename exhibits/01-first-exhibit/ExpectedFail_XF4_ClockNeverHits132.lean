/- Theroma first exhibit v0.1. Core Lean 4.36.0, no Mathlib.
   Spec: SPEC-v0.2.md (amends v0.1; see SPEC.sha256), locked before this file was written. -/
namespace Theroma

/-- n is prime: at least 2, and no m with 2 ≤ m < n divides it. -/
def IsPrime (n : Nat) : Prop := 2 ≤ n ∧ ∀ m, m < n → 2 ≤ m → n % m ≠ 0

instance (n : Nat) : Decidable (IsPrime n) := by unfold IsPrime; exact inferInstance

/-! ## T1: 2 is duality; every later prime is odd -/
theorem T1a_two_is_prime : IsPrime 2 := by decide

theorem T1_primes_after_two_are_odd (p : Nat) (hp : IsPrime p) (h2 : p ≠ 2) : p % 2 = 1 := by
  obtain ⟨hge, hdiv⟩ := hp
  have hlt : 2 < p := by omega
  have := hdiv 2 hlt (Nat.le_refl 2)
  omega

/-! ## T2: every odd number is a centre with equal arms -/
theorem T2a_odd_has_centre (n : Nat) (h : n % 2 = 1) : ∃ r, n = r + 1 + r :=
  ⟨n / 2, by omega⟩

theorem T2_prime_has_centre (p : Nat) (hp : IsPrime p) (h2 : p ≠ 2) : ∃ r, 1 ≤ r ∧ p = r + 1 + r := by
  have hodd := T1_primes_after_two_are_odd p hp h2
  have hge := hp.1
  exact ⟨p / 2, by omega, by omega⟩

theorem T2b_three_is_first_centred_prime :
    IsPrime 3 ∧ 3 = 1 + 1 + 1 ∧ ∀ p, IsPrime p → p ≠ 2 → 3 ≤ p := by
  refine ⟨by decide, rfl, fun p hp h2 => ?_⟩
  have := hp.1; omega

/-! ## T3: negative primes (prime up to sign) -/
def IsPrimeInt (z : Int) : Prop := IsPrime z.natAbs

theorem T3_negative_mirror (z : Int) : IsPrimeInt (-z) ↔ IsPrimeInt z := by
  simp [IsPrimeInt, Int.natAbs_neg]

theorem T3b_first_negative_primes :
    IsPrimeInt (-2) ∧ IsPrimeInt (-3) ∧ IsPrimeInt (-5) ∧ IsPrimeInt (-7) := by
  unfold IsPrimeInt; decide

/-! ## T4: infinity inside the unit -/
/-- (a) Splitting 1 into 2^n equal parts: there are always parts (2^n > 0), and their number
    exceeds any bound N. -/
theorem T4a_halving_never_ends (N : Nat) : (∀ n, 0 < 2 ^ n) ∧ ∃ n, N < 2 ^ n := by
  refine ⟨fun n => Nat.two_pow_pos n, N, ?_⟩
  exact Nat.lt_two_pow_self

/-- (b) Cantor's diagonal: the endless left/right paths cannot be listed by the counting numbers. -/
theorem T4b_paths_cannot_be_listed (f : Nat → (Nat → Bool)) : ∃ path : Nat → Bool, ∀ n, f n ≠ path := by
  refine ⟨fun k => !(f k k), fun n h => ?_⟩
  have := congrFun h n
  cases hb : f n n <;> simp_all

/-! ## T5: the Metonic residue (units of 1/100000 day) -/
def month : Nat := 2953059
def year : Nat := 36524220

theorem T5_metonic_residue :
    235 * month = 19 * year + 8685 ∧ IsPrime 19 ∧ 235 = 5 * 47 ∧ IsPrime 5 ∧ IsPrime 47 ∧
    Nat.gcd 19 235 = 1 := by
  decide

/-! ## T6: the master clock -/
theorem T6a_lcm : Nat.lcm 12 33 = 132 := by decide

/-- SPEC-v0.2: T = 11a + b ≡ 0 (mod 132) exactly at (0,0), (10,22), (11,11), so T = 0 or T = 132. -/
theorem T6_clock_zeros :
    ∀ a, a < 12 → ∀ b, b < 33 →
      ((11 * a + b) % 132 = 0 ↔ (a = 0 ∧ b = 0) ∨ (a = 10 ∧ b = 22) ∨ (a = 11 ∧ b = 11)) := by
  decide

/-! ## T7: centred hexagonal numbers -/
def chex (k : Nat) : Nat := 3 * k * (k + 1) + 1

theorem T7_six_around_one :
    (List.range 6).map chex = [1, 7, 19, 37, 61, 91] ∧
    IsPrime 7 ∧ IsPrime 19 ∧ IsPrime 37 ∧ IsPrime 61 ∧ ¬ IsPrime 91 ∧ 91 = 7 * 13 := by
  decide

/-! ## T8: Law II read as p ↦ 2p + 1 -/
theorem T8_doubling_reading_fails :
    (IsPrime 3 ∧ IsPrime 7) ∧ (IsPrime 5 ∧ IsPrime 11) ∧ (IsPrime 7 ∧ ¬ IsPrime 15) := by
  decide

#print axioms T1a_two_is_prime
#print axioms T1_primes_after_two_are_odd
#print axioms T2a_odd_has_centre
#print axioms T2_prime_has_centre
#print axioms T2b_three_is_first_centred_prime
#print axioms T3_negative_mirror
#print axioms T3b_first_negative_primes
#print axioms T4a_halving_never_ends
#print axioms T4b_paths_cannot_be_listed
#print axioms T5_metonic_residue
#print axioms T6a_lcm
#print axioms T6_clock_zeros
#print axioms T7_six_around_one
#print axioms T8_doubling_reading_fails

/-- EXPECTED FAIL -/
theorem XF4 : ∀ a, a < 12 → ∀ b, b < 33 → (11 * a + b) % 132 = 0 → a = 0 ∧ b = 0 := by decide

end Theroma
