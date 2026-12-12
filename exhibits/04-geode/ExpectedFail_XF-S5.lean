/- Theroma geode exhibit v0.1. Spec: SPEC-GEODE-v0.1.md (locked before build). Core Lean 4.36.0. -/
namespace TheromaGeode

/-! ## Part A: 0^0 and 1^1 in every dimension -/

/-- All points of a d-dimensional grid with n points per side (each point = d coordinates). -/
def grid (n : Nat) : Nat → List (List (Fin n))
  | 0 => [[]]
  | d + 1 => (grid n d).flatMap (fun p => (List.finRange n).map (fun c => c :: p))

theorem sum_map_const {α : Type} (l : List α) (k : Nat) : (l.map fun _ => k).sum = l.length * k := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons, ih, List.length_cons, Nat.succ_mul]; omega

/-- D1: the d-dimensional grid with n per side has n^d points. -/
theorem D1_grid_count (n d : Nat) : (grid n d).length = n ^ d := by
  induction d with
  | zero => rfl
  | succ d ih =>
    simp only [grid, List.length_flatMap, List.length_map, List.length_finRange]
    rw [sum_map_const, ih, Nat.pow_succ]

/-- D2: one point stays one in every dimension; zero per side is empty from dimension 1 up,
    but in dimension 0 there is exactly one point: the empty point, the centre. -/
theorem D2_zero_and_one (d : Nat) :
    (grid 1 d).length = 1 ∧ (1 ≤ d → (grid 0 d).length = 0) ∧ grid 0 0 = [[]] := by
  refine ⟨by rw [D1_grid_count, Nat.one_pow], fun h => by rw [D1_grid_count, Nat.zero_pow h], rfl⟩

/-! ## Part B: the 62-corner solids (counts only; Euler's rule is assumed, not proved) -/

structure Solid where
  V : Nat
  E : Nat
  F : Nat
deriving DecidableEq

/-- Euler's rule for a ball-shaped solid, written without subtraction: V + F = E + 2. -/
def euler (s : Solid) : Prop := s.V + s.F = s.E + 2
instance (s : Solid) : Decidable (euler s) := by unfold euler; exact inferInstance

/-- Every face has k sides and every edge lies on two faces. -/
def faces (k : Nat) (s : Solid) : Prop := k * s.F = 2 * s.E
instance (k : Nat) (s : Solid) : Decidable (faces k s) := by unfold faces; exact inferInstance

def icosahedron : Solid := ⟨12, 30, 20⟩
def dodecahedron : Solid := ⟨20, 30, 12⟩
/-- T: disdyakis triacontahedron. -/
def solidT : Solid := ⟨62, 180, 120⟩
/-- K: deltoidal hexecontahedron. -/
def solidK : Solid := ⟨62, 120, 60⟩

/-- S1 -/
theorem S1_platonic_euler : euler icosahedron ∧ faces 3 icosahedron ∧ euler dodecahedron ∧ faces 5 dodecahedron := by
  decide

/-- S2: 62 = corners + faces + edges of the icosahedron = two poles on each of 31 axes. -/
theorem S2_sixty_two :
    62 = icosahedron.V + icosahedron.F + icosahedron.E ∧ 6 + 10 + 15 = 31 ∧ 2 * 31 = 62 := by
  decide

/-- S3: both 62-corner solids. -/
theorem S3_two_solids :
    solidT.V = 62 ∧ euler solidT ∧ faces 3 solidT ∧ solidT.F = 120 ∧
    solidK.V = 62 ∧ euler solidK ∧ faces 4 solidK ∧ solidK.E = 120 := by
  decide

/-- S4: split each kite of K along one diagonal: +60 edges, faces doubled, corners unchanged. -/
theorem S4_split_kites :
    (⟨solidK.V, solidK.E + solidK.F, 2 * solidK.F⟩ : Solid) = solidT := by
  decide

/-- S5: the fit test. No ball-shaped solid has 62 corners and 120 four-sided faces;
    120 four-sided faces force 240 edges and 122 corners. -/
theorem S5_fit_test :
    (∀ s : Solid, euler s → faces 4 s → s.F = 120 → s.V ≠ 62) ∧
    (∀ s : Solid, euler s → faces 4 s → s.F = 120 → s.E = 240 ∧ s.V = 122) := by
  constructor
  · intro s he hf hF; unfold euler at he; unfold faces at hf; omega
  · intro s he hf hF; unfold euler at he; unfold faces at hf; omega

/-- S6: the symmetry count fits the compass three times. -/
theorem S6_compass : 120 * 3 = 360 := by decide

#print axioms D1_grid_count
#print axioms D2_zero_and_one
#print axioms S1_platonic_euler
#print axioms S2_sixty_two
#print axioms S3_two_solids
#print axioms S4_split_kites
#print axioms S5_fit_test
#print axioms S6_compass

/-- EXPECTED FAIL -/
theorem XFS5 : ∃ E, euler ⟨62, E, 120⟩ ∧ faces 4 ⟨62, E, 120⟩ := ⟨240, by decide⟩

end TheromaGeode
