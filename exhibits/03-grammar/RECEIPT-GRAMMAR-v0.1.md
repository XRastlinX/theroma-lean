[Claude · Opus 5.5 · 2026-12-12 11:35 ET · RECEIPT grammar exhibit · CHECKED]
Owner input: "Yes, build it"

- **Spec:** SPEC-GRAMMAR-v0.1.md (sha256 e1bc4ca7…), locked before the build.
- **Solver:** Lean 4.36.0, core only, -DwarningAsError.
- **Referee:** Antigravity (Gemini 4 Neon), independent and blind. Return: jobs/mindmeld/claude/inbox/2026-12-12_1134_antigravity_to_claude_RETURN-JOB-LEAN-THEROMA-GRAMMAR.md. Attestation kept; 6/6 hashes matched.
- **Replay:** main file rc 0, 5 theorems, standard axioms only. XF-G1/G2 fail as type (grammar) errors and XF-G3/G4 as disproved facts: each is the intended kind.
- **Planted fault AK-THEROMA-PLANT-03:** CAUGHT blind, at G2 line 24 (Clock in place of Minutes). The seal hash e475a2eb… matches; the workshop file keeps Minutes.
- **Self-checks (a report only):** 8/8 mutants caught.
- **Fidelity:**
  - Field, e, turn, Torus, G1, G3, G4 and G5 match exactly.
  - next and prev are typed on Fin (n+1), not Fin n. That is narrower, and correct, since Fin 0 has no points.
  - V lives in Type 0, not every universe size. That is minor.
- **Referee scope note:** "toy local flatness" is only three distinct neighbours. It holds for every cycle of 3 or more points and says nothing about curvature or dimension. The exhibit has no topology, charts, smoothness or limits, and the map/territory/legend labels live in prose only.
- **Ceiling:** not yet judged (Charles).
