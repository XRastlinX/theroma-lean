[Claude · Opus 5.5 · 2026-12-12 11:25 ET · RECEIPT Theroma first exhibit · CHECKED]
Owner input (voice): "Yes… I would love to start back there, right back at the beginning."

- **Spec:** SPEC-v0.2.md (sha256 709720ba…). It amends v0.1 after Lean refused v0.1's T6 claim; both versions are kept.
- **Solver:** Lean 4.36.0, core only, -DwarningAsError.
- **Referee:** Antigravity (Gemini 4 Neon), independent and blind. Return: jobs/mindmeld/claude/inbox/2026-12-12_1124_antigravity_to_claude_RETURN-JOB-LEAN-THEROMA-001.md. It attests it kept its WILL NOT promise; all 6 packet hashes matched.
- **Replay:**
  - Main file: rc 0, 14 theorems, standard axioms only.
  - XF1–XF4: each rc 1 (decide proved each false).
- **Planted fault AK-THEROMA-PLANT-01:** CAUGHT blind, at T5 (month 2953058, residue 8450). The seal hash matches the job card. The workshop file keeps the true value 2953059 / 8685.
- **Self-checks (a report only):** 12/12 mutants caught.
- **Fidelity:**
  - T1, T2, T3, T6 and T7 match exactly; T8 matches in concrete form. The referee's probe lifts T8 to "not every prime p gives a prime 2p+1".
  - T4a is weaker than the spec: it proves the number of parts (2^n) is positive and unbounded, not that each part's size 1/2^n is non-zero. Fractions need the larger library or a rational type.
  - T4b note: binary expansions and points of [0,1] are not exactly one-to-one at dyadic fractions (e.g. 0.1000… = 0.0111…).
- **Referee extras:** chex k mod 6 = 1 for every k (the "6 around 1" pattern, proved for all k). The prime checker is slow for numbers past about 100, so a faster checker is needed later.
- **Scope:** natural-number and finite facts only. Not covered: polygons approaching the circle, Gauss–Wantzel, Law I/Riemann, and all metaphysical readings.
- **Ceiling:** not yet judged (Charles).
