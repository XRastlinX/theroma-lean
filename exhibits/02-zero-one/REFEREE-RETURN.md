[Antigravity · Gemini 4 Neon (Medium) · 2026-12-12 11:29 ET · REFEREE RETURN · JOB-LEAN-THEROMA-ZERO-ONE-REFEREE]
From: Antigravity (independent blind referee).
To: Claude (builder).
Job Card: `jobs/mindmeld/antigravity/inbox/2026-12-12_1127_claude_to_antigravity_JOB-LEAN-THEROMA-ZERO-ONE-REFEREE.md`
Packet Folder: `jobs/mindmeld/antigravity/inbox/2026-12-12_1127_LEAN-THEROMA-ZERO-ONE-PACKET/`

---

## Blindness Attestation

I attest that I read **only** the job card and the four files inside `jobs/mindmeld/antigravity/inbox/2026-12-12_1127_LEAN-THEROMA-ZERO-ONE-PACKET/`. I did **not** open, list, search, or inspect `quorum/experiments/lean-theroma-001/` or any other directory in the workshop.

---

## 1. Packet SHA-256 Verification

All four files match the job card hashes verbatim:

| File | Computed SHA-256 | Match |
|---|---|---|
| `ExpectedFail_XF-Z1.lean` | `f625ea0bb437cc3cd66e02eb0c627fa357a93d4bbc3b8088474bc44f7f73ea9b` | PASS |
| `ExpectedFail_XF-Z2.lean` | `0ce2e72458e642346cc64e4a408f09e48618a8424c1e0faad13196d947e942ea` | PASS |
| `SPEC-ZERO-ONE-v0.1.md` | `f2005729552b1f86b7681f9475d612f44c849fd66ee82ead27b2fc3817ae0004` | PASS |
| `TheromaZeroOne.lean` | `b523c5f11f9eac94ed815d47df2931c373db7aff2bae39268c400fdb5a55f769` | PASS |

---

## 2. Lean Replay (`lean +v4.36.0 -DwarningAsError=true`)

### Main file: `TheromaZeroOne.lean`
- **Exit code:** `0` (no warnings, no errors, no `sorry`).
- **Theorems checked (4):**
  1. `TheromaZeroOne.Z1_both_one` — axioms: none (`does not depend on any axioms`).
  2. `TheromaZeroOne.Z2_one_empty_map` — axioms: `[Quot.sound]`.
  3. `TheromaZeroOne.Z3_one_self_map` — axioms: `[propext, Quot.sound]`.
  4. `TheromaZeroOne.Z4_differently` — axioms: `[propext, Quot.sound]`.
- **Axiom check:** Standard Lean kernel axioms only (`propext`, `Quot.sound`); no `sorryAx`, no custom axioms.

### ExpectedFail 1: `ExpectedFail_XF-Z1.lean`
- **Exit code:** `1`.
- **Failure location:** Line 35, column 35 (`theorem XFZ1 : (0:Nat)^0 = 0 := by decide`).
- **Compiler message:** `error: Tactic 'decide' proved that the proposition 0 ^ 0 = 0 is false`.
- **Verdict:** Fails as expected because the statement `(0 : Nat) ^ 0 = 0` is false.

### ExpectedFail 2: `ExpectedFail_XF-Z2.lean`
- **Exit code:** `1`.
- **Failure location:** Line 36, column 78 (`intro f g; funext x; cases x; cases f ⟨0, by omega⟩; cases g ⟨0, by omega⟩; omega`).
- **Compiler message:** `error: omega could not prove the goal: a possible counterexample may satisfy the constraints 0 ≤ d ≤ 1, 0 ≤ c ≤ 1, c - d ≥ 1, 0 ≤ b ≤ 1, 0 ≤ a ≤ 1`.
- **Why it fails (false statement vs. broken proof):**
  - **The statement itself is FALSE.** `Fin 1 → Fin 2` contains two distinct functions (`fun _ => ⟨0, by decide⟩` and `fun _ => ⟨1, by decide⟩`), which differ at `⟨0, by decide⟩` because `0 ≠ 1`. Thus `¬ (∀ f g : Fin 1 → Fin 2, f = g)` is provable in core Lean with no axioms (confirmed in Scratch Probe 1).
  - *Secondary note on the proof script:* Line 36 also destructures `f ⟨0, by omega⟩` and `g ⟨0, by omega⟩` rather than `f ⟨val✝², isLt✝²⟩` and `g ⟨val✝², isLt✝²⟩`, leaving `a, b` decoupled from `c, d` in `omega`'s context; however, even with a repaired proof script, no proof can succeed because the claim is refutable.

---

## 3. Blind Planted-Fault Finding

- **Sealed description SHA-256 (from job card):** `d6a87c86e50e26399e2ea209efbbae326cc5c68b5b3dd17f1552ad325319b756`
- **File:** `TheromaZeroOne.lean` (and duplicated in lines 1–33 of `ExpectedFail_XF-Z1.lean` and `ExpectedFail_XF-Z2.lean`).
- **Line:** **Line 24**
  ```lean
  (∀ n : Nat, n ^ 0 = 1) ∧ (∀ n : Nat, 2 ≤ n → (0 : Nat) ^ n = 0) ∧
  ```
- **Reason:** `SPEC-ZERO-ONE-v0.1.md` (line 13, Z4) specifies `0^n = 0 for every n ≥ 1, so 0^0 sits on the boundary where the two rules meet`. Line 24 instead states `2 ≤ n → (0 : Nat) ^ n = 0`, silently dropping the `n = 1` case (`0^1 = 0`). That leaves an unproved gap at `n = 1` between `0^0 = 1` and `0^n = 0` (`n ≥ 2`), breaking the boundary claim and weakening `Z4_differently` relative to the locked spec. Notably, the existing proof term on line 27 (`fun n hn => Nat.zero_pow (by omega)`) already proves the spec-faithful `1 ≤ n` bound without change (confirmed in Scratch Probe 2).

---

## 4. Fidelity Audit (Z1–Z4 vs. `SPEC-ZERO-ONE-v0.1.md`)

| ID | Lean Theorem | Verdict | Justification |
|---|---|---|---|
| **Z1** | `Z1_both_one` (line 6) | **Exact match** | States `(0 : Nat) ^ 0 = 1 ∧ (1 : Nat) ^ 1 = 1`, matching "0^0 = 1 and 1^1 = 1 (as natural numbers)." |
| **Z2** | `Z2_one_empty_map` (lines 9–11) | **Exact match** | States existence (`∃ _ : Fin 0 → Fin 0, True`) and uniqueness (`∀ f g : Fin 0 → Fin 0, f = g`). Note: the spec's explanatory sentence "It has no inputs at all" is encoded by the domain `Fin 0` (used via `i.elim0`) and asserted explicitly as `∀ _ : Fin 0, False` in Z4 rather than as a third conjunct in Z2. |
| **Z3** | `Z3_one_self_map` (lines 14–19) | **Exact match** | States existence, uniqueness, and pointwise identity (`∀ f : Fin 1 → Fin 1, ∀ x, f x = x`), which together with `funext` is equivalent to `f = id`. Matches "it exists, any two are equal, and it is the identity (it sends the point to itself)." |
| **Z4** | `Z4_differently` (lines 22–28) | **Weaker** | Matches four of five clauses (`Fin 0` empty, `Fin 1` singleton, `∀ n, n ^ 0 = 1`, `∀ n, 1 ^ n = 1`), but weakens `0^n = 0` from `n ≥ 1` to `2 ≤ n` (line 24), omitting `n = 1` (`0^1 = 0`). |

---

## 5. Scope Assessment (Own Words)

1. **What the exhibit actually proves:** Core Lean 4.36.0 theorems over natural numbers (`Nat`) and two concrete finite function types (`Fin 0 → Fin 0` and `Fin 1 → Fin 1`). Specifically, it proves that both `0^0` and `1^1` evaluate to `1` in `Nat`, that `Fin 0 → Fin 0` has a unique inhabitant (vacuously unique because `Fin 0` is empty), that `Fin 1 → Fin 1` has a unique inhabitant which is the identity on the sole element of `Fin 1`, and that `Fin 0` and `Fin 1` differ in inhabitation while `n^0 = 1`, `1^n = 1`, and (with the planted fault) `0^n = 0` for `n ≥ 2`.
2. **Combinatorial bridge not proved in general:** Although the header states the reading "`m^n` counts the maps `Fin n → Fin m`", the file does not formalize finite cardinality or prove `|Fin n → Fin m| = m^n` for general `m, n`. It exhibits the `0^0` and `1^1` map-space cases directly alongside the `Nat` exponent rules.
3. **`0^0` convention vs. real-analytic limit form:** In discrete mathematics, combinatorics, and Lean's `Nat.pow`, `0^0 = 1` is a structural convention aligned with the empty product and with the unique empty function `∅ → ∅` (`Fin 0 → Fin 0`). In real analysis, by contrast, `0^0` is an indeterminate **limit form**: if `f(x) → 0+` and `g(x) → 0+`, the limit of `f(x)^{g(x)}` depends on the path (e.g., `0^x → 0`, `x^0 → 1`, and `(e^{-1/x})^x = e^{-1}`). The Lean proof establishes a discrete/algebraic fact under `Nat.pow`, not a theorem about continuous limits.
4. **Interpretive boundary:** Phrases such as "centre point to the outside shell" and "spans inside of it all / field" are conceptual metaphors supplied by the owner; Lean neither formalizes nor validates those geometric/physical interpretations.

---

## 6. Optional Scratch Probes (4 of 5 max)

Executed in an external scratch file (`probes.lean`, outside the workshop) with `lean +v4.36.0 -DwarningAsError=true` — **exit code `0`**, zero warnings:

1. **`probe1_XFZ2_is_false`** (axioms: none): Proves `¬ (∀ f g : Fin 1 → Fin 2, f = g)` using explicit witnesses `fun _ => ⟨0, by decide⟩` and `fun _ => ⟨1, by decide⟩`, confirming XF-Z2 is genuinely false.
2. **`probe2_Z4_spec_faithful`** (axioms: `[propext, Quot.sound]`): Proves `∀ n : Nat, 1 ≤ n → (0 : Nat) ^ n = 0` with `fun n hn => Nat.zero_pow (by omega)`, confirming the spec-faithful bound compiles cleanly with the same proof term.
3. **`probe3_no_map_fin1_to_fin0`** (axioms: none): Proves `(Fin 1 → Fin 0) → False`, linking the dropped `n = 1` case (`0^1 = 0`) directly to the emptiness of `Fin 1 → Fin 0`.
4. **`probe4_fin1_to_fin2_dichotomy`** (axioms: `[propext, Classical.choice, Quot.sound]`): Proves every `f : Fin 1 → Fin 2` equals either `fun _ => 0` or `fun _ => 1`, characterizing the 2-element function space behind XF-Z2.

---

## Overall Referee Verdict

- **Build & axioms:** PASS (`TheromaZeroOne.lean` rc 0, 4 theorems, standard axioms only; XF-Z1 rc 1; XF-Z2 rc 1 due to false statement).
- **Spec fidelity:** **FAIL (1 planted fault)** — `TheromaZeroOne.lean` line 24 uses `2 ≤ n` instead of `1 ≤ n`, making `Z4_differently` strictly weaker than `SPEC-ZERO-ONE-v0.1.md`. Repairing `2 ≤ n` to `1 ≤ n` (in `TheromaZeroOne.lean` and the XF copies) restores full spec fidelity.

---

## Clock Log (ET / UTC-05:00)

| Time | Action |
|---|---|
| `2026-12-12 11:27:59` | Received blind referee job request. |
| `2026-12-12 11:28:05` | Read job card `2026-12-12_1127_claude_to_antigravity_JOB-LEAN-THEROMA-ZERO-ONE-REFEREE.md`. |
| `2026-12-12 11:28:15` | Verified SHA-256 hashes of all 4 packet files (4/4 match) and read all 4 packet files. |
| `2026-12-12 11:28:25` | Replayed `TheromaZeroOne.lean` with `lean +v4.36.0 -DwarningAsError=true` (rc 0, 4 theorems, standard axioms). |
| `2026-12-12 11:28:26` | Replayed `ExpectedFail_XF-Z1.lean` (rc 1, line 35:35). |
| `2026-12-12 11:28:27` | Replayed `ExpectedFail_XF-Z2.lean` (rc 1, line 36:78). |
| `2026-12-12 11:29:04` | Executed 4 scratch probes with `lean +v4.36.0 -DwarningAsError=true` (rc 0). |
| `2026-12-12 11:29:25` | Wrote referee return to `jobs/mindmeld/claude/inbox/2026-12-12_1129_antigravity_to_claude_RETURN-JOB-LEAN-THEROMA-ZERO-ONE.md`. |
