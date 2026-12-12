/- Theroma zero-one exhibit v0.1. Spec: SPEC-ZERO-ONE-v0.1.md (locked before build).
   Reading: m^n counts the maps from n places to m places (Fin n → Fin m). -/
namespace TheromaZeroOne

/-- Z1: both equal one. -/
theorem Z1_both_one : (0 : Nat) ^ 0 = 1 ∧ (1 : Nat) ^ 1 = 1 := by decide

/-- Z2: 0^0, exactly one map from nothing to nothing (the empty map). -/
theorem Z2_one_empty_map :
    (∃ _ : Fin 0 → Fin 0, True) ∧ ∀ f g : Fin 0 → Fin 0, f = g :=
  ⟨⟨fun i => i, trivial⟩, fun _ _ => funext fun i => i.elim0⟩

/-- Z3: 1^1, exactly one map from the one point to itself, and it is the identity. -/
theorem Z3_one_self_map :
    (∃ _ : Fin 1 → Fin 1, True) ∧ (∀ f g : Fin 1 → Fin 1, f = g) ∧
    ∀ f : Fin 1 → Fin 1, ∀ x, f x = x := by
  have h : ∀ a b : Fin 1, a = b := fun a b => by
    cases a; cases b; simp only [Fin.mk.injEq]; omega
  exact ⟨⟨id, trivial⟩, fun f g => funext fun x => h _ _, fun f x => h _ _⟩

/-- Z4: "but differently": the domains differ, and 0^0 sits where two rules meet. -/
theorem Z4_differently :
    (∀ _ : Fin 0, False) ∧ (∃ p : Fin 1, ∀ q : Fin 1, q = p) ∧
    (∀ n : Nat, n ^ 0 = 1) ∧ (∀ n : Nat, 1 ≤ n → (0 : Nat) ^ n = 0) ∧
    (∀ n : Nat, (1 : Nat) ^ n = 1) := by
  refine ⟨fun i => i.elim0, ⟨0, fun q => ?_⟩, fun n => Nat.pow_zero n,
    fun n hn => Nat.zero_pow hn, fun n => Nat.one_pow n⟩
  cases q; apply Fin.ext; simp only [Fin.val_zero]; omega

#print axioms Z1_both_one
#print axioms Z2_one_empty_map
#print axioms Z3_one_self_map
#print axioms Z4_differently

theorem XFZ2 : ∀ f g : Fin 1 → Fin 2, f = g := by
  intro f g; funext x; cases x; cases f ⟨0, by omega⟩; cases g ⟨0, by omega⟩; omega

end TheromaZeroOne
