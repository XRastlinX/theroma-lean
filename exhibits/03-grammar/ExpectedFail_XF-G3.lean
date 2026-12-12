/- Theroma grammar exhibit v0.1: map (lattice), territory (circle, toy form), legend (field).
   Spec: SPEC-GRAMMAR-v0.1.md (locked before build). Core Lean 4.36.0. -/
namespace TheromaGrammar

/-- A field (the legend): a rule giving each point a value. -/
def Field (P V : Type) : Type := P → V

/-- One turn of an n-point circle. -/
def next {n : Nat} (x : Fin (n + 1)) : Fin (n + 1) := ⟨(x.val + 1) % (n + 1), Nat.mod_lt _ (Nat.succ_pos n)⟩
/-- One turn back. -/
def prev {n : Nat} (x : Fin (n + 1)) : Fin (n + 1) := ⟨(x.val + n) % (n + 1), Nat.mod_lt _ (Nat.succ_pos n)⟩

abbrev Clock := Fin 12
abbrev Minutes := Fin 60

/-- G1: twelve turns return every hour; no smaller positive number of turns returns any. -/
theorem G1_clock_period :
    (∀ x : Clock, Nat.repeat next 12 x = x) ∧ ∀ k, k < 12 → 0 < k → ∀ x : Clock, Nat.repeat next k x ≠ x := by
  decide

/-- G2: toy local flatness on the clock and on the minute circle. -/
theorem G2_locally_flat :
    (∀ x : Clock, prev x ≠ x ∧ x ≠ next x ∧ prev x ≠ next x ∧ prev (next x) = x ∧ next (prev x) = x) ∧
    (∀ x : Minutes, prev x ≠ x ∧ x ≠ next x ∧ prev x ≠ next x ∧ prev (next x) = x ∧ next (prev x) = x) := by
  decide

/-- The map placed in the territory: hour x sits at minute 5x. -/
def e (x : Clock) : Minutes := ⟨5 * x.val, by omega⟩

/-- G3: the embedding is one-to-one, one hour turn is five minute turns, and it is not onto. -/
theorem G3_map_in_territory :
    (∀ x y : Clock, e x = e y → x = y) ∧ (∀ x : Clock, e (next x) = Nat.repeat next 5 (e x)) ∧
    ¬ (∀ m : Minutes, ∃ x : Clock, e x = m) := by
  decide

/-- Turning a field: the value that was at the previous point. -/
def turn {V : Type} (f : Field Clock V) : Field Clock V := fun x => f (prev x)

/-- G4: the legend turns with the map, for every kind of value. -/
theorem G4_legend_turns_with_map {V : Type} (f : Field Clock V) (x : Clock) : turn f (next x) = f x := by
  have h : ∀ y : Clock, prev (next y) = y := by decide
  simp only [turn, h]

abbrev Torus := Clock × Clock
def turn1 (p : Torus) : Torus := (next p.1, p.2)
def turn2 (p : Torus) : Torus := (p.1, next p.2)

/-- G5: the two turns of the torus commute, and twelve of either return every point. -/
theorem G5_torus :
    (∀ p : Torus, turn1 (turn2 p) = turn2 (turn1 p)) ∧
    (∀ p : Torus, Nat.repeat turn1 12 p = p) ∧ (∀ p : Torus, Nat.repeat turn2 12 p = p) := by
  have h : ∀ x : Clock, Nat.repeat next 12 x = x := G1_clock_period.1
  have h1 : ∀ k (q : Torus), Nat.repeat turn1 k q = (Nat.repeat next k q.1, q.2) := by
    intro k; induction k with
    | zero => intro q; rfl
    | succ k ih => intro q; simp only [Nat.repeat, ih, turn1]
  have h2 : ∀ k (q : Torus), Nat.repeat turn2 k q = (q.1, Nat.repeat next k q.2) := by
    intro k; induction k with
    | zero => intro q; rfl
    | succ k ih => intro q; simp only [Nat.repeat, ih, turn2]
  exact ⟨fun p => rfl, fun p => by rw [h1, h], fun p => by rw [h2, h]⟩

#print axioms G1_clock_period
#print axioms G2_locally_flat
#print axioms G3_map_in_territory
#print axioms G4_legend_turns_with_map
#print axioms G5_torus

/-- EXPECTED FAIL (fact): the hour map is onto the minutes. -/
theorem XFG3 : ∀ m : Minutes, ∃ x : Clock, e x = m := by decide

end TheromaGrammar
