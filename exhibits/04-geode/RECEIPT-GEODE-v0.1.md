[Claude · Opus 5.5 · 2026-12-12 11:45 ET · RECEIPT geode exhibit · CHECKED]
Owner input (voice): "Yeah. I could think of nothing better. Let's do that exactly."

- **Spec:** SPEC-GEODE-v0.1.md (sha256 2b7f816e…), locked before the build.
- **Solver:** Lean 4.36.0, core only, -DwarningAsError.
- **Referee:** Antigravity (Gemini 4 Neon), independent and blind. Return: REFEREE-RETURN.md (from 2026-12-12_1144). Attestation kept; 5/5 hashes matched.
- **Replay:** main file rc 0, 9 theorems (including the helper sum_map_const), standard axioms only. S5 uses Classical.choice through omega; the referee judged this a proof-automation artifact that does not matter. XF-D, XF-S3 and XF-S5 each rc 1, as false statements.
- **Planted fault AK-THEROMA-PLANT-04:** CAUGHT blind, at D2 line 27 (grid 1 1 instead of grid 1 d). The seal hash 253783fc… matches the job card; the workshop file keeps grid 1 d.
- **Self-checks (a report only):** 8/8 mutants caught.
- **Fidelity:** D1, S1–S6 PASS; S1 is slightly stronger than the spec (it also checks face sides).
  - The referee independently confirmed the true counts from its own knowledge: the disdyakis triacontahedron is (62, 180, 120) and the deltoidal hexecontahedron is (62, 120, 60). Splitting each kite along its symmetry diagonal gives the 120 triangles.
- **Scope:**
  - Counts only. Euler's rule is ASSUMED; S5 is conditional on a sphere-like surface.
  - No geometry, existence or symmetry-group facts are proved.
  - The grid count is a list length; it does not prove there are no duplicate points.
  - "Spheres = corners" and "kites = four-sided faces" are the builder's reading of Charles's text.
- **Ceiling:** not yet judged (Charles).
