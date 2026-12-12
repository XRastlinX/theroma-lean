[Claude · Opus 5.5 · 2026-12-12 11:20 ET · SPEC v0.2 · LOCKED BEFORE REBUILD · amends v0.1]
Owner input (voice, 2026-12-12): "Yes… I would love to start back there, right back at the beginning", in answer to "Shall we build a small Theroma first exhibit in Lean next…". The sources are his voice account today and quorum/THEROMA-REFOCUS-2026-12-12.md.

# Theroma first exhibit v0.1

**File:** TheromaExhibit.lean (namespace Theroma). Lean 4.36.0 core, no Mathlib, no sorry, standard axioms only.

**Definition used throughout:** `IsPrime n` means n ≥ 2 and no m with 2 ≤ m < n divides n. Divisibility is written as `n % m = 0`.

## Claims and the exact readings tested
| ID | His idea (paraphrased from his words) | Exact statement proved |
|---|---|---|
| T1 | "2 is duality… after that all the even" | 2 is prime; every prime other than 2 is odd. |
| T2 | "3 with 1 center as the middle and the other as the diameter" | Every odd n is r + 1 + r (a centre with equal arms). So every prime other than 2 is r + 1 + r with r ≥ 1. 3 is the smallest such prime (r = 1). |
| T3 | "there has to be a negative prime" | Using integer primality *up to sign* (z is prime iff \|z\| is prime): −z is prime iff z is prime. −2, −3, −5 and −7 are prime. |
| T4 | "inside a finite 1, infinity can still exist as fractal" | (a) Halving never ends: for every n, 1 split into 2^n equal parts gives parts that are all non-zero, and the count of parts exceeds any bound. (b) The endless left/right paths (functions ℕ → Bool, one for each binary expansion of a point in the unit) cannot all be listed: no function from ℕ onto them (Cantor's diagonal). |
| T5 | "the remainder", the Metonic bridge | With a 29.53059-day month and a 365.2422-day year (both in units of 1/100000 day), 235 months exceed 19 years by 8685 units (0.08685 day, about 2 h 5 min). 19 is prime; 235 = 5 · 47, with 5 and 47 prime; gcd(19, 235) = 1. |
| T6 | Theroma Axiom 15, the master clock | lcm(12, 33) = 132. For a < 12 and b < 33, T = 11a + b is 0 mod 132 exactly when (a, b) is (0, 0), (10, 22) or (11, 11), i.e. T = 0 or T = 132. |
| T7 | "6 around 1": centred hexagonal numbers | c(k) = 3k(k+1) + 1 gives 1, 7, 19, 37, 61, 91. 7, 19, 37 and 61 are prime; 91 = 7 · 13 is not. |
| T8 | Law II, "a prime keeps its unity after doubling and centering", read as p ↦ 2p + 1 | This **reading fails**: 3 ↦ 7 and 5 ↦ 11 are prime, but 7 ↦ 15 is not. Proved as a counterexample (a residue, not a defeat of the law; his own definition is still needed). |

## Expected-fail (must NOT compile)
- **XF1:** "every odd number above 1 is prime" (fails at 9).
- **XF2:** 91 is prime.
- **XF3:** Law II's 2p + 1 reading holds at 7.

## Not covered (scope)
- The prime polygons approaching the circle (needs real numbers; Mathlib).
- Gauss–Wantzel constructibility.
- Law I's Riemann claim (not a proof).
- The metaphysical readings: "master template", the three infinities as self, place-time and relation.
- The month and year lengths are inputs, not derived.

## Amendment log
- **2026-12-12 11:20: spec error found by Lean in v0.1.** v0.1's T6 said "132 is never hit". \`decide\` proved that statement false: 11·10 + 22 = 132 and 11·11 + 11 = 132. This was the builder's error in writing the spec; the refocus brief had the correct reading ("only at T = 0 or 132"). T6 is restated above. SPEC-v0.1.md is kept unchanged as the record.
- **XF4 added:** the v0.1 wording of T6 must NOT compile.
