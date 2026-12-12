# Theroma Lean Digest v0.1
*A source for the Theroma notebook. Written by Claude (Opus 5.5) on 2026-12-12 at 11:36 ET from four checked Lean receipts (Part 4 added at 11:46 ET).*

## How to read this digest
Charles McClure's Theroma began with a few simple questions:
- How do 0 and 1 relate?
- How can the monad be both the centre and the circumference?
- What makes the clock and the compass?

On 12 December 2026 some of those first ideas were written as exact statements and checked by **Lean**, a proof checker. Lean accepts a statement only when every step is proved.

Each check followed the same method:
1. The exact statements were written down and locked before any proof was written.
2. Every proof was then replayed by a second AI (Antigravity) that had not seen the builder's work.
3. A deliberate error was hidden in each copy it received, and it found every one.

Every claim below carries one label:

| Label | Meaning |
|---|---|
| **PROVED** | Lean checked it and the independent referee confirmed it. |
| **REFUTED** | Lean showed the statement is false. |
| **CHARLES'S READING** | The meaning or interpretation is Charles's; Lean does not judge it. |
| **NOT CHECKED YET** | It needs a larger maths library, Charles's own exact definition, or it is not a mathematical claim. |

A proof covers only the exact statement checked, nothing wider.

---

## Part 1: Duality, the centre and the residue

**PROVED. 2 is duality.** 2 is prime, and every prime after 2 is odd.

**PROVED. Every prime after 2 has a centre.** Each one can be written as *arm + centre + arm*, with equal arms. 3 is the first: one step left, the centre, one step right. Placed on a line around zero, 3 spans −1.5 to +1.5.

**PROVED. Negative primes are mirror twins.** If a number counts as prime by its size (ignoring the sign), then −2, −3, −5 and −7 are primes, each the mirror of a positive prime.

**PROVED. Infinity lives inside the one, in two senses:**
- Halving never ends. Split one into 2, 4, 8 … parts and the number of parts passes any bound you name.
- The endless left/right paths inside one cannot all be listed. Whatever list you make, a path can be built that differs from every path on it (Cantor's diagonal).

*Note:* this counts the pieces. Showing that each piece's *size* stays above zero needs fractions, which is not checked yet.

**PROVED. The Metonic residue.** Take a month of 29.53059 days and a year of 365.2422 days (both are inputs, not derived). Then 235 months run 0.08685 of a day longer than 19 years, about 2 hours 5 minutes. 19 is prime; 235 = 5 × 47, and both are prime.

**PROVED. The master clock (Axiom 15).** 132 is the least common multiple of 12 and 33. The clock value T = 11a + b (with a from 0 to 11 and b from 0 to 32) is a multiple of 132 at exactly three settings, which give T = 0 or T = 132.

**REFUTED. "The 132 clock never strikes 132."** This sentence came from the builder's own first written statement, not from Charles. Lean found the two settings where it does strike 132. The error is kept on record.

**PROVED. Six around one.** The centred hexagonal numbers are 1, 7, 19, 37, 61, 91 …. 7, 19, 37 and 61 are prime, and 91 = 7 × 13 is not. The referee also proved that every one of them leaves remainder 1 when divided by 6.

**REFUTED (one reading only). Law II as "p becomes 2p + 1".** This reading works for 3 → 7 and 5 → 11, but 7 → 15 is not prime. **NOT CHECKED YET:** Law II itself, which needs Charles's exact meaning of "doubling and centering".

---

## Part 2: 0⁰ and 1¹ are both one, differently

**PROVED. Both equal one.** 0⁰ = 1 and 1¹ = 1.

**PROVED. 0⁰ is the empty map.** There is exactly one way to send nothing to nothing, and it has no inputs at all.

**PROVED. 1¹ is the point held to itself.** There is exactly one way to send the one point to itself, and it is the identity.

**PROVED. 0⁰ sits on a boundary.** Every number to the power 0 is 1. Zero to any power from 1 upward is 0. 1 to any power stays 1.

**CHARLES'S READING.** 0⁰ as "the centre point to the outside shell", and 1¹ as "the spans inside it all, the field".

**NOT CHECKED YET:**
- The general rule that the number of ways to send n places into m places is mⁿ. Only the 0⁰ and 1¹ cases were shown.
- In calculus with limits, 0⁰ is left undefined. 0⁰ = 1 is the counting answer, and it is the one used here.

---

## Part 3: Map, territory and legend

These terms come from Charles's analogy: the lattice is the map, the manifold is the territory, the field is the legend.

**PROVED. The map (a lattice).** The 12-hour clock returns home after exactly 12 turns, and never sooner.

**PROVED. The territory in miniature.** On the 12-point clock and on the 60-point minute circle, every point has two distinct neighbours, like −1, 0, +1 on a line.

**PROVED. The map sits in the territory.** Hour x sits at minute 5x. No two hours share a spot, one hour turn equals five minute turns, and most minutes are not hours.

**PROVED. The legend turns with the map.** Whatever a field records at each hour, turning the clock carries every value along exactly.

**PROVED. The torus.** Two clocks turning independently: the order of turning does not matter, and 12 turns of either brings every point home.

**PROVED. The grammar holds.** Lean refused "use a field's value as a point" and "apply a point as if it were a field" as type errors, not just as false statements.

**NOT CHECKED YET.** A real, smooth manifold. The "territory" here is a 60-point toy circle. True curvature, dimension and smoothness need the larger maths library.

---

## Part 4: The geode, in every dimension

These come from Charles's "Super Geode & Torsion Navigation System" paper of 25 April 2026, which describes "120 kite planes and 62 spherical fields". Here the spheres are read as corners and the kites as four-sided faces. That reading is the builder's.

**PROVED. One stays one in every dimension.** A d-dimensional grid with n points per side has nᵈ points. With one point per side, every dimension has exactly one point.

**PROVED. Zero collapses, except at the centre.** With zero points per side, the grid is empty in every dimension from 1 up. In dimension 0 it holds exactly one point, the empty point. That is 0⁰ = 1, seen as the centre.

**PROVED. 62 is the icosahedron in full.** 62 = 12 + 20 + 30: the icosahedron's corners, faces and edges. Also 6 + 10 + 15 = 31 axes, and 2 × 31 = 62: thirty-one above, thirty-one below.

**PROVED (counts). Two real solids have 62 corners:**
- one with 120 triangles and 180 edges (the disdyakis triacontahedron);
- one with 60 kites and 120 edges (the deltoidal hexecontahedron).

Both satisfy Euler's rule, corners − edges + faces = 2. Split each of the 60 kites down its middle and you get the 120-triangle solid exactly.

**PROVED (fit test). 62 corners and 120 kites cannot both hold.** No ball-shaped solid has 62 corners and 120 four-sided faces. 120 such faces would force 240 edges and 122 corners. So the geode is either 60 kites on 62 corners, or 120 half-kites (triangles) on 62 corners.

**PROVED. The compass.** 120 × 3 = 360.

**NOT CHECKED YET:**
- Euler's rule itself is assumed, not proved.
- That these solids exist as real shapes, and their symmetry group, are known mathematics not formalised here.
- The 67 Hz carrier and other physical claims in the paper are not mathematical claims.

---

## Still waiting for Lean
- **NOT CHECKED YET.** Prime polygons approaching the circle (needs real numbers).
- **NOT CHECKED YET.** Which prime polygons a compass can draw exactly (Gauss–Wantzel).

**CHARLES'S READING. The master template.** "A master template we colour inside" is a worldview, not a theorem.

**NOT CHECKED YET.** Law I's claim to prove the Riemann Hypothesis. It is not a proof, and is kept as an inspiring image.

## Sources
Every claim above traces to a receipt, a referee return and a locked spec in this repository's `exhibits/` folders:
- RECEIPT-v0.1.md, RECEIPT-ZERO-ONE-v0.1.md, RECEIPT-GRAMMAR-v0.1.md, RECEIPT-GEODE-v0.1.md;
- SPEC-v0.2.md, SPEC-ZERO-ONE-v0.1.md, SPEC-GRAMMAR-v0.1.md, SPEC-GEODE-v0.1.md.

Lean 4.36.0, core library only. Every proof uses only Lean's standard axioms.
