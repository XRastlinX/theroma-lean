[Claude · Opus 5.5 · 2026-12-12 11:30 ET · SPEC GRAMMAR v0.1 · LOCKED BEFORE BUILD]
Owner input (voice): "A lot of this needs to be Lean verified just for the sake of the grammar itself." Then, to "Shall we build a small 'map, territory, legend' grammar exhibit…": "Yes, build it".

**File:** TheromaGrammar.lean (namespace TheromaGrammar). Core Lean 4.36.0, no Mathlib, no sorry.

**Vocabulary (the grammar):**
- **Lattice** (the map): a finite set of discrete points. Here `Fin n`.
- **Circle** (the territory, in toy form): `Fin n` with a turn `next` and its inverse `prev`. The finer circle `Fin 60` stands for the territory; the true smooth circle is out of scope.
- **Field** (the legend): `Field P V := P → V`, a rule giving each point a value.
- **Torus:** `Fin 12 × Fin 12`, two clocks turning independently.

| ID | Exact statement |
|---|---|
| G1 | On the 12-clock, 12 turns return every point to itself, and no smaller positive number of turns (1–11) returns any point. |
| G2 | Local flatness (toy): on Fin 12 and on Fin 60, every point's neighbours prev x, x, next x are three distinct points, like −1, 0, +1 on a line. Also prev (next x) = x and next (prev x) = x. |
| G3 | The map sits in the territory: e : Fin 12 → Fin 60, e x = 5x, is injective, and e (next x) = next⁵ (e x) (one hour = five minutes). It is not onto: some minute points are not hours. |
| G4 | The legend turns with the map: for every type V and every field f : Fin 12 → V, the turned field (turn f) x := f (prev x) satisfies (turn f) (next x) = f x. |
| G5 | Torus: turning the first circle then the second equals turning the second then the first, at every point; 12 turns of either circle return every point. |

**Expected fail (must NOT compile):**
- XF-G1, grammar: a field's value is used as a point (`(f x : Fin 12)` where f : Field (Fin 12) Nat).
- XF-G2, grammar: a lattice point is applied as if it were a field.
- XF-G3, fact: e is onto.
- XF-G4, fact: the 12-clock returns after 6 turns.

**Scope:**
- Finite toy only. The "manifold" is a 12- or 60-point cycle, and "local flatness" means three distinct neighbours, not smooth charts.
- Real manifolds, smooth fields and limits need Mathlib.
- The map/territory/legend reading is his; Lean checks types and the facts G1–G5 only.
