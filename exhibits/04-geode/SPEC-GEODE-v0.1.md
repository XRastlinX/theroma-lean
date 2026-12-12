[Claude · Opus 5.5 · 2026-12-12 11:36 ET · SPEC GEODE v0.1 · LOCKED BEFORE BUILD]
Owner input: "Yeah. I could think of nothing better. Let's do that exactly… the geode's underway too", in answer to "Shall we build the geode exhibit in Lean next…".
Source: his "Super Geode & Torsion Navigation System" (2026-04-25): "exactly 120 kite planes and 62 spherical fields".

**File:** TheromaGeode.lean (namespace TheromaGeode). Core Lean 4.36.0, no sorry.

## Part A: 0^0 and 1^1 in every dimension
- **grid n d:** the list of all points of a d-dimensional grid with n points per side. Each point is a list of d coordinates in Fin n.

| ID | Exact statement |
|---|---|
| D1 | For all n, d: the length of grid n d is n^d. |
| D2 | For every d: grid 1 d has exactly 1 point. grid 0 d has 0 points when d ≥ 1. grid 0 0 has exactly 1 point, the empty point (the centre). |

## Part B: the 62-corner solids
A solid is recorded by its counts (V corners, E edges, F faces). Euler's rule for a ball-shaped solid, V − E + F = 2, is **ASSUMED, not proved** (proving it needs topology). "Each edge on two faces" is written as (sides per face) · F = 2E.

| ID | Exact statement |
|---|---|
| S1 | The icosahedron (12, 30, 20) and the dodecahedron (20, 30, 12) satisfy V + F = E + 2. |
| S2 | 62 = 12 + 20 + 30 (the icosahedron's corners + faces + edges). The rotation axes number 6 + 10 + 15 = 31, and 2 · 31 = 62 (31 above, 31 below). |
| S3 | Solid T (disdyakis triacontahedron) is (62, 180, 120) with triangles (3 · 120 = 2 · 180). Solid K (deltoidal hexecontahedron) is (62, 120, 60) with kites (4 · 60 = 2 · 120). Both satisfy V + F = E + 2. |
| S4 | Splitting each of K's 60 kites along one diagonal adds 60 edges and doubles the faces. That gives (62, 180, 120): T's counts. |
| S5 | **The fit test.** No (V, E, F) with V + F = E + 2 and 4F = 2E has V = 62 and F = 120. With 120 four-sided faces the rule forces E = 240 and V = 122. |
| S6 | 120 · 3 = 360 (the symmetry count fits the compass three times). |

## Expected fail
- **XF-D:** grid 0 0 has 0 points.
- **XF-S5:** some (62, E, 120) with four-sided faces satisfies the rule.
- **XF-S3:** K has 120 faces.

## Scope
- Counts only. The solids' actual geometry, Euler's formula itself, and that T and K exist as convex solids are known mathematics, NOT proved here.
- 67 Hz, torsion and "the atom as a galaxy copy" are not mathematical claims and are not checked.
- "Spheres" are read as corners (nodes), and "kites" as four-sided faces. Those readings are the builder's, from his text.
