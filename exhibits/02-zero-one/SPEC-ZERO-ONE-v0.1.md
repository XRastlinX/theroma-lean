[Claude · Opus 5.5 · 2026-12-12 11:23 ET · SPEC ZERO-ONE v0.1 · LOCKED BEFORE BUILD]
Owner input (voice): "how zero to the power of zero and one to the power of one equal one, but differently… zero to the power of zero would imply the center point to the outside shell, while one to the power of one would be the spans inside of it all or that field."

**File:** TheromaZeroOne.lean (namespace TheromaZeroOne). Core Lean 4.36.0, no sorry.

**Reading tested:** m^n counts the ways to send n places into m places, i.e. the functions from a set of size n to a set of size m (Fin n → Fin m).

| ID | His idea | Exact statement |
|---|---|---|
| Z1 | both equal 1 | 0^0 = 1 and 1^1 = 1 (as natural numbers). |
| Z2 | 0^0: "centre point to the shell", the empty map | There is exactly one map Fin 0 → Fin 0: one exists, and any two are equal. It has no inputs at all. |
| Z3 | 1^1: "the span inside", the one point held to itself | There is exactly one map Fin 1 → Fin 1: it exists, any two are equal, and it is the identity (it sends the point to itself). |
| Z4 | "but differently" | The domains differ: Fin 0 has no elements; Fin 1 has one. Every exponent rule meets at 0^0: n^0 = 1 for all n, and 0^n = 0 for every n ≥ 1, so 0^0 sits on the boundary where the two rules meet. Also 1^n = 1 for every n: the unit stays one across every span. |

**Expected fail:** XF-Z1: 0^0 = 0. XF-Z2: two maps Fin 1 → Fin 2 are always equal.

**Scope:**
- Natural numbers and finite sets only.
- In real-number analysis 0^0 is an indeterminate *limit form*; Lean's choice 0^0 = 1 is the standard counting convention, not a fact about limits.
- The readings "centre to shell" and "field of spans" are his interpretation; the file proves the counts and the identity only.
