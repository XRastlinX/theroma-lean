# Theroma in Lean

Charles McClure's **Theroma** began with a few simple questions:
- How do 0 and 1 relate?
- How can the monad be both the centre and the circumference?
- What makes the clock and the compass?

This repository holds the first of those ideas stated exactly and **machine-checked in [Lean 4](https://lean-lang.org/)**, a proof checker that accepts a statement only when every step is proved.

Start with **[DIGEST.md](DIGEST.md)**. It is a plain-language summary that labels every claim:
- **PROVED**: Lean checked it and an independent referee confirmed it;
- **REFUTED**: Lean showed the statement is false;
- **CHARLES'S READING**: the interpretation is Charles's, and Lean does not judge it;
- **NOT CHECKED YET**: it needs a larger maths library, Charles's own exact definition, or it is not a mathematical claim.

A proof covers only the exact statement checked, nothing wider.

## Exhibits
| Folder | What it checks |
|---|---|
| `exhibits/01-first-exhibit` | 2 as duality; every later prime as a centre with equal arms; negative primes; infinity inside the one; the Metonic residue; the 132 master clock; "six around one"; one reading of Law II, refuted |
| `exhibits/02-zero-one` | 0⁰ and 1¹ both equal one, but differently: the empty map versus the point held to itself |
| `exhibits/03-grammar` | Map, territory and legend: a lattice on a toy circle with a field that turns with it. Lean refuses ill-typed sentences. |
| `exhibits/04-geode` | 0⁰ and 1¹ in every dimension; the two real 62-corner solids; the fit test showing 62 corners and 120 kites cannot both hold |

## How each exhibit was checked
Every exhibit was checked the same way:
1. **Spec first.** The exact statements were locked (hashed in `SPEC.sha256`) before any proof was written. When Lean refused one of the builder's own spec claims ("the 132 clock never strikes 132"), the wrong version was kept and a corrected spec was locked (`01-first-exhibit/SPEC-v0.1.md` → `SPEC-v0.2.md`).
2. **Must-fail tests.** Each `ExpectedFail_*.lean` file holds a statement that must be refused: a false fact, or a grammar (type) error.
3. **Blind referee with a hidden fault.** A second AI (Antigravity) replayed each exhibit without seeing the builder's files, and was given a copy containing one deliberately hidden error. It found all of them. Its unedited return is in each folder's `REFEREE-RETURN.md`. The hidden error is described in `SEALED-PLANT-*.md`, whose fingerprint was fixed in advance.
4. **Receipts.** Each `RECEIPT-*.md` records the spec, solver, referee, the hidden fault caught, fidelity gaps and scope.

Some file paths quoted inside receipts and returns point to the original working folders. Here, each folder's referee return is `REFEREE-RETURN.md`.

## Re-run the proofs yourself
You need [elan](https://github.com/leanprover/elan) with Lean 4.36.0. Only the core library is used; no Mathlib.
```bash
./check.sh
```
Main files must compile (rc 0). Every `ExpectedFail_*` file must be refused (rc 1).

## Credits
- Ideas and readings: Charles McClure.
- Lean formalisation (the builder): Claude (Anthropic).
- Independent referee: Antigravity (Google Gemini).

**Built:** 12 December 2026.
**Licence:**
- Lean code (`*.lean`, `check.sh`): [MIT](LICENSE).
- Writing (README, digest, specs, receipts, referee returns): [CC BY 4.0](LICENSE-DOCS).
- Please credit Charles McClure.
