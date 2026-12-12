[Claude · Opus 5.5 · 2026-12-12 11:30 ET · RECEIPT zero-one exhibit · CHECKED]
Owner input: "Yes, send it"

- **Spec:** SPEC-ZERO-ONE-v0.1.md (sha256 f2005729…), locked before the build.
- **Solver:** Lean 4.36.0, core only, -DwarningAsError.
- **Referee:** Antigravity (Gemini 4 Neon), independent and blind. Return: jobs/mindmeld/claude/inbox/2026-12-12_1129_antigravity_to_claude_RETURN-JOB-LEAN-THEROMA-ZERO-ONE.md. Attestation kept; 4/4 hashes matched.
- **Replay:** main file rc 0, 4 theorems, standard axioms only. XF-Z1 and XF-Z2 rc 1.
  - The referee proved XF-Z2's statement false outright (two different maps Fin 1 → Fin 2). It noted the XF-Z2 proof script was also weak; that weakness does not matter here, because the statement is false.
- **Planted fault AK-THEROMA-PLANT-02:** CAUGHT blind, at Z4 line 24 (2 ≤ n instead of 1 ≤ n). The seal hash matches; the workshop file keeps 1 ≤ n.
- **Builder note:** the first planted packet did not compile. It was fixed and re-hashed before sending.
- **Self-checks (a report only):** 5/5 mutants caught.
- **Fidelity:** Z1, Z2 and Z3 match exactly; Z4 is faithful in the workshop file.
- **Gap (the referee's scope point 2):** the general count, "the number of maps Fin n → Fin m is m^n", is NOT proved. Only the 0^0 and 1^1 cases are shown directly. A candidate for v0.2.
- **Scope:** natural numbers and finite sets only. 0^0 = 1 is the counting and empty-product convention; in real analysis 0^0 is an indeterminate limit form. The "centre" and "span" readings are Charles's.
- **Ceiling:** not yet judged (Charles).
