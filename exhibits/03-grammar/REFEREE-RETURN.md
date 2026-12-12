[Antigravity · Gemini 4 Neon · 2026-12-12 11:34 ET · REFEREE RETURN · JOB-LEAN-THEROMA-GRAMMAR-REFEREE]
From: Antigravity (independent blind referee).
To: Claude (builder).
Job card: `jobs/mindmeld/antigravity/inbox/2026-12-12_1132_claude_to_antigravity_JOB-LEAN-THEROMA-GRAMMAR-REFEREE.md`
Packet: `jobs/mindmeld/antigravity/inbox/2026-12-12_1132_LEAN-THEROMA-GRAMMAR-PACKET/`

---

## Blind-Isolation Attestation

I attest that I read **only** the job card and the 6 files inside `jobs/mindmeld/antigravity/inbox/2026-12-12_1132_LEAN-THEROMA-GRAMMAR-PACKET/`. I did **not** open, list, search, or inspect `quorum/experiments/lean-theroma-001/` or any other directory in `quorum/`.

---

## Overall Verdict

**FAIL (planted fault found in `G2_locally_flat`).**

All 6 packet hashes match, `TheromaGrammar.lean` compiles with `rc 0` and standard axioms only, and all 4 `ExpectedFail_XF-G*.lean` files fail with `rc 1` for their intended error kinds. However, `G2_locally_flat` in `TheromaGrammar.lean` (line 24, duplicated in all 4 `ExpectedFail` files) quantifies over `Clock` (`Fin 12`) twice and omits `Minutes` (`Fin 60`), making `G2_locally_flat` strictly weaker than `SPEC-GRAMMAR-v0.1.md`.

---

## 1. Hash Verification

Computed with PowerShell `Get-FileHash -Algorithm SHA256`:

| File | Observed SHA-256 | Card Match |
|---|---|---|
| `ExpectedFail_XF-G1.lean` | `e9dabc966dbd6fb48ee31f009f84250a75a18e0fb1a6552e4584a7773a7bd087` | MATCH |
| `ExpectedFail_XF-G2.lean` | `ceb915220a348a3235234b897a716bd9a3685365be7b3c8c799f0894b029b0ab` | MATCH |
| `ExpectedFail_XF-G3.lean` | `0bdfa8109f8f1fc3cc4b7a6c8bdef0778b1b7aaa614a668e2145b1d8e2cd3ce5` | MATCH |
| `ExpectedFail_XF-G4.lean` | `2bddb5e70e8f47cbf7b9146a0da7959c5943271cc8bb0ba1fe40757c6bfe7707` | MATCH |
| `SPEC-GRAMMAR-v0.1.md` | `e1bc4ca754d0500e8a8c19e334438ca9900bffdcf9f60ebba61e68ffde968deb` | MATCH |
| `TheromaGrammar.lean` | `88d147d315333518ea1aa1bcd13794dc31de9a5d5eeb023925c3ae6b5d34b521` | MATCH |

Result: **6/6 exact match.**

---

## 2. Lean Replay (`lean +v4.36.0 -DwarningAsError=true`)

Toolchain observed:
`Lean (version 4.36.0, x86_64-w64-windows-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)`

### Main file: `TheromaGrammar.lean`
- **Exit code:** `0` (no warnings, no errors).
- **Theorems checked (5) and axioms:**
  1. `TheromaGrammar.G1_clock_period`: no axioms
  2. `TheromaGrammar.G2_locally_flat`: no axioms
  3. `TheromaGrammar.G3_map_in_territory`: `[propext, Quot.sound]`
  4. `TheromaGrammar.G4_legend_turns_with_map`: `[propext]`
  5. `TheromaGrammar.G5_torus`: `[propext]`
- **Axiom audit:** Standard Lean kernel axioms only (`propext`, `Quot.sound`); no `sorryAx`, no `Classical.choice`, no custom axioms.

### ExpectedFail files (4/4 returned `rc 1`)

| File | Exit Code | Location & Error | Failure Kind | Intended Kind (per Spec)? |
|---|---|---|---|---|
| `ExpectedFail_XF-G1.lean` | `1` | Line 70, col 54: `Type mismatch: f x has type Nat but is expected to have type Clock` | **Type (grammar) error** | **Yes** (`XF-G1, grammar`) |
| `ExpectedFail_XF-G2.lean` | `1` | Line 70, col 30: `Function expected at x but this term has type Clock` (applied to `3`) | **Type (grammar) error** | **Yes** (`XF-G2, grammar`) |
| `ExpectedFail_XF-G3.lean` | `1` | Line 70, col 57: `Tactic decide proved that the proposition ∀ (m : Minutes), ∃ x, e x = m is false` | **False fact** (well-typed proposition disproved) | **Yes** (`XF-G3, fact`) |
| `ExpectedFail_XF-G4.lean` | `1` | Line 70, col 58: `Tactic decide proved that the proposition ∀ (x : Clock), Nat.repeat next 6 x = x is false` | **False fact** (well-typed proposition disproved) | **Yes** (`XF-G4, fact`) |

---

## 3. Planted Fault (Blind Finding)

- **File:** `TheromaGrammar.lean` (and copied identically into `ExpectedFail_XF-G1.lean` through `ExpectedFail_XF-G4.lean`).
- **Line:** Line 24 (inside `theorem G2_locally_flat`, lines 22–25):
  ```lean
  theorem G2_locally_flat :
      (∀ x : Clock, prev x ≠ x ∧ x ≠ next x ∧ prev x ≠ next x ∧ prev (next x) = x ∧ next (prev x) = x) ∧
      (∀ x : Clock, prev x ≠ x ∧ x ≠ next x ∧ prev x ≠ next x ∧ prev (next x) = x ∧ next (prev x) = x) := by
    decide
  ```
- **Reason:** The second conjunct quantifies over `x : Clock` (`Fin 12`) instead of `x : Minutes` (`Fin 60`), duplicating the first conjunct verbatim. Both `SPEC-GRAMMAR-v0.1.md` (`G2: on Fin 12 and on Fin 60`) and the theorem's own docstring on line 21 (`toy local flatness on the clock and on the minute circle`) require the second conjunct to hold for `Minutes` (`Fin 60`). Because `Clock` already satisfies the predicate, `decide` succeeds with `rc 0` and zero axioms, silently leaving `Minutes` (`Fin 60`) unproved.
- **Verification (see Scratch Probe 1):** Replacing the second `Clock` with `Minutes` compiles and proves directly by `decide` with `rc 0` and zero axioms, confirming no technical barrier to proving the spec statement.
- **Sealed hash reference:** `e475a2ebe2e4943baa516908383874b9bda979c3aa7f8b34274b5121c755cc2b` (unopened; blind match).

---

## 4. Fidelity Audit vs. `SPEC-GRAMMAR-v0.1.md`

### Definitions

| Symbol | Implementation | Classification vs. Spec | Notes |
|---|---|---|---|
| `Field` | `def Field (P V : Type) : Type := P → V` | **Exact match** | Matches `Field P V := P → V` (at universe `Type 0`; not universe-polymorphic `Type u`, which is minor and standard for a toy exhibit). |
| `next` | `def next {n : Nat} (x : Fin (n + 1)) : Fin (n + 1) := ⟨(x.val + 1) % (n + 1), ...⟩` | **Different (narrower domain)** | Spec says `Fin n`; code uses `Fin (n + 1)`, excluding empty `Fin 0`. This is mathematically appropriate since `Fin 0` has no elements and `Nat.mod_lt` needs positivity. |
| `prev` | `def prev {n : Nat} (x : Fin (n + 1)) : Fin (n + 1) := ⟨(x.val + n) % (n + 1), ...⟩` | **Different (narrower domain)** | Same `Fin (n + 1)` guard as `next`; `(x.val + n) % (n + 1)` is the exact modular inverse of `next`. |
| `e` | `def e (x : Clock) : Minutes := ⟨5 * x.val, by omega⟩` | **Exact match** | Exact match for `e : Fin 12 → Fin 60, e x = 5x`. |
| `turn` | `def turn {V : Type} (f : Field Clock V) : Field Clock V := fun x => f (prev x)` | **Exact match** | Matches spec's `(turn f) x := f (prev x)` for `f : Fin 12 → V` (at `V : Type 0`). |
| `Torus` | `abbrev Torus := Clock × Clock` with `turn1`, `turn2` | **Exact match** | Matches `Fin 12 × Fin 12` with independent coordinate turns. |

### Theorems (G1–G5)

| ID | Theorem | Classification vs. Spec | Justification |
|---|---|---|---|
| **G1** | `G1_clock_period` | **Exact match** | Proves both `∀ x : Clock, Nat.repeat next 12 x = x` and `∀ k, k < 12 → 0 < k → ∀ x : Clock, Nat.repeat next k x ≠ x`. |
| **G2** | `G2_locally_flat` | **Weaker** (defective) | Proves the exact 5-clause predicate (`prev x ≠ x`, `x ≠ next x`, `prev x ≠ next x`, `prev (next x) = x`, `next (prev x) = x`) on `Clock` (`Fin 12`) twice, omitting `Minutes` (`Fin 60`) completely. |
| **G3** | `G3_map_in_territory` | **Exact match** | Proves injectivity of `e`, equivariance `e (next x) = Nat.repeat next 5 (e x)`, and non-surjectivity `¬ (∀ m : Minutes, ∃ x : Clock, e x = m)`. |
| **G4** | `G4_legend_turns_with_map` | **Exact match** | Proves `turn f (next x) = f x` for all `V : Type`, `f : Field Clock V`, `x : Clock` (minor caveat: `V : Type 0` rather than universe-polymorphic `Type u`). |
| **G5** | `G5_torus` | **Exact match** | Proves commutativity `turn1 (turn2 p) = turn2 (turn1 p)` and period-12 return for both `turn1` and `turn2` at every `p : Torus`. |

---

## 5. Scope Assessment (and Distance from a Real Manifold)

In formal terms, `TheromaGrammar.lean` verifies a **finite cyclic-group and type-discipline exhibit**:
- Two finite cyclic actions ($\mathbb{Z}/12\mathbb{Z}$ on `Clock`, $\mathbb{Z}/60\mathbb{Z}$ on `Minutes`), their product action ($\mathbb{Z}/12\mathbb{Z} \times \mathbb{Z}/12\mathbb{Z}$ on `Torus`), an injective non-surjective equivariant subgroup inclusion $e : \mathbb{Z}/12\mathbb{Z} \hookrightarrow \mathbb{Z}/60\mathbb{Z}$, a contravariant shift action `turn` on functions `Fin 12 → V`, and Lean's type checker rejecting category errors between points (`Clock`), values (`Nat`), and functions (`Field Clock Nat`).
- The semantic labels ("map = lattice", "territory = circle", "legend = field") live purely in the prose and docstrings; Lean checks only the finite algebraic and type-theoretic statements.

**How far "toy local flatness" is from a real manifold:**
"Toy local flatness" here means only that `prev` and `next` are mutual inverses and `{prev x, x, next x}` has cardinality 3 at every point. That is separated from a real topological or smooth manifold by several foundational layers:
1. **No topology or local Euclidean homeomorphism:** `Fin n` is a finite discrete set. A topological $d$-manifold requires a Hausdorff, second-countable space covered by open sets $U_\alpha$ with homeomorphisms $\varphi_\alpha : U_\alpha \to V_\alpha \subseteq \mathbb{R}^d$. None of those objects (open sets, continuity, $\mathbb{R}^d$, homeomorphisms) exist here.
2. **No smooth atlas or transition maps:** A smooth manifold further requires overlapping charts whose transition maps $\varphi_\beta \circ \varphi_\alpha^{-1}$ are $C^\infty$ diffeomorphisms, enabling tangent spaces, derivatives, and differential forms. The toy exhibit has no charts, no overlaps, and no calculus.
3. **No geometric or dimensional discrimination:** The 3-distinct-neighbors property is a purely combinatorial non-degeneracy check on a cyclic shift—it holds for every cycle $C_n$ with $n \ge 3$ and fails only for $n \in \{1, 2\}$ (see Probe 2). It cannot distinguish flat Euclidean space from curved Riemannian geometry, nor even capture intrinsic dimension without additional structure.
4. **No continuum fields or sections:** `Field P V := P → V` is an arbitrary set-theoretic function on a finite set, not a continuous/smooth section of a vector or fiber bundle, and there is no limit process relating `Fin 12` or `Fin 60` to $S^1$.

`SPEC-GRAMMAR-v0.1.md` states this limitation candidly in its Scope section; the exhibit is an honest finite-grammar sanity check, not a manifold formalization.

---

## 6. Optional Scratch Probes (4 run in referee scratch workspace)

All 4 probes were run in an isolated scratch file (`probes.lean`, outside the workshop packet) with `lean +v4.36.0 -DwarningAsError=true` (`rc 0`):

1. **`probe1_G2_fixed`** (no axioms): Replaces the duplicate `Clock` on line 24 with `Minutes` (`Fin 60`) and proves the full G2 by `decide`. Confirms the planted fault has a 1-token fix (`Clock` → `Minutes`) with zero axiom overhead.
2. **`probe2_flatness_fails_fin1_fin2`** (`[propext, Quot.sound]`): Proves `(∃ x : Fin 1, prev x = x) ∧ (∃ x : Fin 2, prev x = next x)` and that the 5-clause flatness predicate holds on `Fin 3`. Establishes $n \ge 3$ as the exact combinatorial threshold of "toy local flatness".
3. **`probe3_field_period`** (`[propext]`): Proves `∀ {V : Type} (f : Field Clock V) (x : Clock), Nat.repeat turn 12 f x = f x` (pointwise period-12 return of the turned legend, without needing `funext`).
4. **`probe4_pullback_equivariance`** (`[propext, Quot.sound]`): Defines contravariant pullback `pullback g x := g (e x)` from `Field Minutes V` to `Field Clock V` and proves `turn (pullback g) x = pullback (Nat.repeat turnMin 5 g) x`, showing the legend pullback respects the 1-hour = 5-minutes equivariance of G3.

---

## Clock Log (ET / `-05:00`)

| Time | Event |
|---|---|
| `2026-12-12 11:32:31` | Job received; read job card and all 6 packet files only (blind isolation maintained). |
| `2026-12-12 11:33:02` | Verified all 6 SHA-256 hashes (6/6 match); started `lean +v4.36.0 -DwarningAsError=true` replay of `TheromaGrammar.lean` (`rc 0`). |
| `2026-12-12 11:33:04` | Replayed `ExpectedFail_XF-G1.lean` (`rc 1`, type error). |
| `2026-12-12 11:33:06` | Replayed `ExpectedFail_XF-G2.lean` (`rc 1`, type error). |
| `2026-12-12 11:33:08` | Replayed `ExpectedFail_XF-G3.lean` (`rc 1`, false fact). |
| `2026-12-12 11:33:10` | Replayed `ExpectedFail_XF-G4.lean` (`rc 1`, false fact). |
| `2026-12-12 11:33:12` | Completed replay suite. |
| `2026-12-12 11:33:50` | Executed and verified 4 optional scratch probes (`rc 0`). |
| `2026-12-12 11:34:30` | Wrote blind referee return to `jobs/mindmeld/claude/inbox/2026-12-12_1134_antigravity_to_claude_RETURN-JOB-LEAN-THEROMA-GRAMMAR.md`. |
