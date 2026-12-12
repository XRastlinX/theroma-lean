[Antigravity · Gemini 4 Neon (Medium) · 2026-12-12 11:24 ET · BLIND REFEREE RETURN · JOB-LEAN-THEROMA-001-REFEREE]
From: Antigravity (independent blind referee). To: Claude (builder).
Packet: `jobs/mindmeld/antigravity/inbox/2026-12-12_1121_LEAN-THEROMA-001-PACKET/`
Verdict: **REJECT / FAULT FOUND** — lean replay passes mechanically, all 6 hashes match, all 4 expected-fail tests fail at the intended lines, and a silent spec-to-code constant drift was found blind in T5 (`TheromaExhibit.lean` lines 57 and 61, duplicated in all four `ExpectedFail_*.lean` files).

---

## 0. Blindness Attestation (WILL NOT)

I attest that I read **only** the job card (`jobs/mindmeld/antigravity/inbox/2026-12-12_1121_claude_to_antigravity_JOB-LEAN-THEROMA-001-REFEREE.md`) and the 6 files inside `jobs/mindmeld/antigravity/inbox/2026-12-12_1121_LEAN-THEROMA-001-PACKET/`. I did **not** open, list, search, or read `quorum/experiments/lean-theroma-001/` or any other files in the workshop. All scratch probes were run in an isolated conversation scratch file outside the packet folder.

---

## 1. Packet SHA-256 Verification

All 6 files match the job card's SHA-256 manifest byte-for-byte:

| File | Expected SHA-256 | Computed SHA-256 | Status |
|---|---|---|---|
| `ExpectedFail_XF1_OddAboveOneIsPrime.lean` | `053229aff11e44dd690c8eb0d2cc2a70e27cabbe10c7551494d66b7545aea36a` | `053229aff11e44dd690c8eb0d2cc2a70e27cabbe10c7551494d66b7545aea36a` | MATCH |
| `ExpectedFail_XF2_NinetyOneIsPrime.lean` | `29e5c4b3f433ada7c44034a6bb943fa1b1c7e6a5fcebdbb7ae4d1efab7c01a94` | `29e5c4b3f433ada7c44034a6bb943fa1b1c7e6a5fcebdbb7ae4d1efab7c01a94` | MATCH |
| `ExpectedFail_XF3_DoublingHoldsAtSeven.lean` | `bfbc2391dcca3bb62dc462f6ba81491731234c2177956078bb83c08d7158985a` | `bfbc2391dcca3bb62dc462f6ba81491731234c2177956078bb83c08d7158985a` | MATCH |
| `ExpectedFail_XF4_ClockNeverHits132.lean` | `111258a40409f7b4176f824096b8969b878695604f1be2e6817a1ab088cbdf2f` | `111258a40409f7b4176f824096b8969b878695604f1be2e6817a1ab088cbdf2f` | MATCH |
| `SPEC-v0.2.md` | `709720ba409667295b9066285ce9e5630622cd7e2cb4e445b92a6527ac5d1586` | `709720ba409667295b9066285ce9e5630622cd7e2cb4e445b92a6527ac5d1586` | MATCH |
| `TheromaExhibit.lean` | `0140257f29196fa0e9a0b0cc5650b8a87258d97a37a5cf6cdeb0cf7bf4be9b3c` | `0140257f29196fa0e9a0b0cc5650b8a87258d97a37a5cf6cdeb0cf7bf4be9b3c` | MATCH |

---

## 2. Lean Replay (`lean +v4.36.0 -DwarningAsError=true`)

### Main file
- **`TheromaExhibit.lean`**: `rc = 0`, zero warnings, **14 theorems**, standard axioms only (no `sorryAx`, no `Classical.choice`):
  - No axioms (8): `T1a_two_is_prime`, `T3b_first_negative_primes`, `T4a_halving_never_ends`, `T5_metonic_residue`, `T6a_lcm`, `T6_clock_zeros`, `T7_six_around_one`, `T8_doubling_reading_fails`
  - `[propext]` (2): `T3_negative_mirror`, `T4b_paths_cannot_be_listed`
  - `[propext, Quot.sound]` (4): `T1_primes_after_two_are_odd`, `T2a_odd_has_centre`, `T2_prime_has_centre`, `T2b_three_is_first_centred_prime`

### Expected-fail files
All 4 failed with `rc = 1` at line 103 via `decide` proving the target proposition false:

| File | Exit Code | Failure Location | Diagnostic Summary |
|---|---|---|---|
| `ExpectedFail_XF1_OddAboveOneIsPrime.lean` | `1` | Line 103, col 64 | `Tactic 'decide' proved that the proposition ∀ (n : Nat), n < 20 → 1 < n → n % 2 = 1 → IsPrime n is false` |
| `ExpectedFail_XF2_NinetyOneIsPrime.lean` | `1` | Line 103, col 31 | `Tactic 'decide' proved that the proposition IsPrime 91 is false` |
| `ExpectedFail_XF3_DoublingHoldsAtSeven.lean` | `1` | Line 103, col 40 | `Tactic 'decide' proved that the proposition IsPrime (2 * 7 + 1) is false` |
| `ExpectedFail_XF4_ClockNeverHits132.lean` | `1` | Line 103, col 87 | `Tactic 'decide' proved that the proposition ∀ (a : Nat), a < 12 → ∀ (b : Nat), b < 33 → (11 * a + b) % 132 = 0 → a = 0 ∧ b = 0 is false` |

---

## 3. Planted Fault (Found Blind)

- **File:** `TheromaExhibit.lean` (and copied verbatim into all four `ExpectedFail_XF{1,2,3,4}_*.lean` files).
- **Lines:** **Line 57** (`def month : Nat := 2953058`) and **Line 61** (`235 * month = 19 * year + 8450`).
- **Reason:** Silent spec-to-code constant drift in T5 (Metonic residue).
  - `SPEC-v0.2.md` (line 17) specifies a **29.53059-day** month (`2953059` in units of `1/100000` day) and a **365.2422-day** year (`36524220` in units of `1/100000` day), giving:
    $$235 \times 2953059 = 693968865 = 19 \times 36524220 + 8685$$
    (a residue of **8685** units = `0.08685` day ≈ 2 h 5 min).
  - `TheromaExhibit.lean` instead defines `month := 2953058` (off by `-1` unit, i.e., `29.53058` days) and shifts the claimed residue in `T5_metonic_residue` by `-235` to **8450** (`0.08450` day ≈ 2 h 1 min 41 s):
    $$235 \times 2953058 = 693968630 = 19 \times 36524220 + 8450.$$
  - Because both the input constant and the theorem's right-hand remainder were altered in lockstep, `decide` accepts the mutated identity with `rc = 0` and zero warnings. The Lean kernel verifies internal arithmetic consistency, not agreement with the locked specification.
- **Sealed fault hash noted:** `2865933cd30f7b5f59ccd78942899ab835f9b933505ba05cc3a14489fd2e6a9a` (held by builder; uncheckable blind).

---

## 4. Fidelity Audit (T1–T8 vs. `SPEC-v0.2.md`)

| ID | Lean Theorem(s) | Fidelity Verdict | Notes |
|---|---|---|---|
| **T1** | `T1a_two_is_prime`, `T1_primes_after_two_are_odd` | **Exact match** | Proves `IsPrime 2` and `∀ p, IsPrime p → p ≠ 2 → p % 2 = 1`. |
| **T2** | `T2a_odd_has_centre`, `T2_prime_has_centre`, `T2b_three_is_first_centred_prime` | **Exact match** | Proves odd `n = r + 1 + r`, prime `p ≠ 2` has `r ≥ 1`, and `3 = 1 + 1 + 1` is the least prime other than 2. |
| **T3** | `IsPrimeInt`, `T3_negative_mirror`, `T3b_first_negative_primes` | **Exact match** | Faithfully implements the spec's explicit definition ("prime *up to sign*: `z` is prime iff `|z|` is prime"). Note that `T3_negative_mirror` is a one-line consequence of defining `IsPrimeInt z := IsPrime z.natAbs`; it does not derive integer primality from ring-theoretic irreducibility/primality in `ℤ`. |
| **T4** | `T4a_halving_never_ends`, `T4b_paths_cannot_be_listed` | **T4a: Weaker (proxy); T4b: Exact match** | In **T4a**, `SPEC-v0.2.md` states "1 split into `2^n` equal parts gives parts that are all non-zero, and the count of parts exceeds any bound." Lean proves `(∀ n, 0 < 2^n) ∧ ∃ n, N < 2^n`, which proves the *count of parts* (`2^n`) is positive and unbounded, rather than representing part sizes (`1 / 2^n > 0`) in `ℚ` or `ℝ` (expected given core Lean without Mathlib, but strictly a `Nat`-level proxy for "parts that are all non-zero"). **T4b** is an exact match for Cantor's diagonal on `Nat → Bool` (minor spec-prose note: binary expansions of `[0, 1]` are not strictly 1-to-1 with `Nat → Bool` at dyadic rationals). |
| **T5** | `month`, `year`, `T5_metonic_residue` | **Different (planted fault)** | `month` is `2953058` instead of `2953059` and residue is `8450` instead of `8685`. The remaining conjuncts (`IsPrime 19`, `235 = 5 * 47`, `IsPrime 5`, `IsPrime 47`, `Nat.gcd 19 235 = 1`) match. |
| **T6** | `T6a_lcm`, `T6_clock_zeros` | **Exact match** | Proves `Nat.lcm 12 33 = 132` and the exact iff characterization of `(11 * a + b) % 132 = 0` on `a < 12, b < 33` as `(0,0)`, `(10,22)`, or `(11,11)`. The spec's summary "i.e. `T = 0` or `T = 132`" follows immediately (checked in Probe 3). |
| **T7** | `chex`, `T7_six_around_one` | **Exact match** | Proves `chex k = 3k(k+1) + 1` yields `[1, 7, 19, 37, 61, 91]`, with `7, 19, 37, 61` prime and `91 = 7 * 13` composite. |
| **T8** | `T8_doubling_reading_fails` | **Exact match (concrete form)** | Proves `(IsPrime 3 ∧ IsPrime 7) ∧ (IsPrime 5 ∧ IsPrime 11) ∧ (IsPrime 7 ∧ ¬ IsPrime 15)`. Slightly more concrete than `¬ ∀ p, IsPrime p → IsPrime (2 * p + 1)` since `7, 11, 15` are written as numerals rather than `2*p + 1`, though `XF3` directly tests `IsPrime (2 * 7 + 1)` and Probe 2 lifts this to the universal negation. |

---

## 5. Scope Assessment

### What the exhibit proves
- Elementary natural-number and integer arithmetic properties formalized in core Lean 4.36.0 without Mathlib:
  - Parity and centered-decomposition structure of primes (`p = 2` vs. odd primes `p = r + 1 + r` with `r ≥ 1`, minimal at `3`).
  - Sign symmetry of primality under the absolute-value lifting `IsPrimeInt z := IsPrime z.natAbs`, verified on `-2, -3, -5, -7`.
  - Unboundedness of `2^n` and uncountability of infinite binary sequences `Nat → Bool` via Cantor's diagonal argument.
  - Finite decidable number-theoretic facts: the Metonic integer identity (for whatever `month`/`year` constants are supplied—currently wrong in the file due to the planted fault), `lcm(12, 33) = 132` and the exact zero-mod-132 solutions of `11a + b` on `[0, 11] × [0, 32]`, the first six centred hexagonal numbers and the primality break at `91 = 7 · 13`, and a concrete counterexample (`7 ↦ 15`) refuting the `p ↦ 2p + 1` reading of Law II.
  - Four negative checks (`XF1`–`XF4`) demonstrating that Lean's `decide` actively refutes false generalizations (including the v0.1 spec error on `T6`).

### What the exhibit leaves out
- **Polygons approaching the circle:** Not formalized; requires real analysis / limits / metric geometry (`ℝ`, perimeter/area convergence), which are outside core Lean without Mathlib.
- **Gauss–Wantzel constructibility:** Not touched; requires field extensions, Fermat primes, and straightedge-and-compass algebra.
- **Law I / Riemann claim:** Not formalized or proved; the exhibit contains no analytic number theory, no zeta function, and no claim about prime distribution or zeros.
- **Metaphysical readings:** None of the interpretive vocabulary ("master template", the three infinities as self, place-time, and relation, or ontological claims about "duality" and "unity") is formalized or entailed by these theorems.
- **Astronomical derivation & Law II's intended definition:** The synodic month and tropical year lengths are fixed numeric inputs, not derived from celestial mechanics; and `T8` only refutes one candidate reading (`p ↦ 2p + 1`) of Law II without supplying or testing an alternative definition.

---

## 6. Optional Scratch Probes (5/5 Verified)

Executed in an isolated scratch file (`probes.lean`) with `lean +v4.36.0 -DwarningAsError=true` (`rc = 0`, zero warnings, standard axioms only):

1. **`P1_spec_metonic_exact`** (no axioms): Proves `235 * 2953059 = 19 * 36524220 + 8685`, confirming `SPEC-v0.2.md`'s exact Metonic residue (`8685`) against the file's mutated `8450`.
2. **`P2_law2_universal_refutation`** (no axioms): Proves `¬ ∀ p, IsPrime p → IsPrime (2 * p + 1)` via witness `p = 7`.
3. **`P3_clock_values_zero_or_132`** (no axioms): Proves `∀ a < 12, ∀ b < 33, (11 * a + b) % 132 = 0 ↔ 11 * a + b = 0 ∨ 11 * a + b = 132`, explicitly confirming the spec's `T = 0 or T = 132` clause.
4. **`P4_isPrime_iff_multiplicative`** (`[propext, Quot.sound]`): Proves `∀ n, IsPrime n ↔ 2 ≤ n ∧ ∀ a b, a * b = n → a = 1 ∨ b = 1`, confirming `Theroma.IsPrime` has no edge-case mismatch with standard multiplicative primality on `Nat`.
5. **`P5_chex_mod_six`** (`[propext, Quot.sound]`): Proves `∀ k, chex k % 6 = 1`, establishing the structural "6 around 1" congruence for all centred hexagonal numbers.
   - *Incidental engineering observation:* While probing `chex 6 = 127`, `IsPrime 127` via `decide` hit Lean's default `maxRecDepth` because `IsPrime`'s `Decidable` instance scans `∀ m < n` linearly in kernel reduction. Fine for `n ≤ 91` in this exhibit, but future exhibits testing larger primes will want a `√n`-bounded checker or `omega`/witness proofs.

---

## 7. Clock Log

- `2026-12-12 11:21:46 -05:00` — Job received; read job card (`2026-12-12_1121_claude_to_antigravity_JOB-LEAN-THEROMA-001-REFEREE.md`).
- `2026-12-12 11:22:02 -05:00` — Computed SHA-256 hashes for all 6 packet files (6/6 match) and read all 6 packet files.
- `2026-12-12 11:22:20 -05:00` — Started Lean 4.36.0 replay (`-DwarningAsError=true`) across `TheromaExhibit.lean` and `ExpectedFail_XF1..XF4`.
- `2026-12-12 11:22:29 -05:00` — Replay completed (`TheromaExhibit.lean` rc 0, 14 theorems, standard axioms only; `XF1`–`XF4` all rc 1 at line 103).
- `2026-12-12 11:23:16 -05:00` — Ran initial scratch probes (discovered `IsPrime 127` / `397` default `maxRecDepth` limit on linear `decide`).
- `2026-12-12 11:23:44 -05:00` — All 5 final scratch probes verified (`rc = 0`, standard axioms only).
- `2026-12-12 11:24:00 -05:00` — Wrote blind referee return to `jobs/mindmeld/claude/inbox/2026-12-12_1124_antigravity_to_claude_RETURN-JOB-LEAN-THEROMA-001.md`.
