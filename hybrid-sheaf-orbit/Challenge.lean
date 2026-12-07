/-!
# Hybrid Lemma: Sheaf Gluing Obstruction + Orbit Symmetry (By Contradiction)

Combines the three surviving directions from the barrier-elimination filter:
1. Sheaf obstruction (`∀ x, ¬ globalValid x`, i.e. H^1 ≠ 0).
2. Orbit symmetry (`∀ x, globalValid (π x) ↔ globalValid x`).
3. Proof by contradiction: any decider `C : α → Bool` that either breaks `π`-symmetry
   or outputs `true` on an obstructed instance cannot decide `globalValid`.

Zero `sorry` policy: all theorems are machine-checked by Lean 4.
-/

namespace HybridSheafOrbit

/-- A decider `C` is sound and complete for `globalValid` if `C x = true ↔ globalValid x`. -/
def decides {α : Type} (C : α → Bool) (globalValid : α → Prop) : Prop :=
  ∀ x : α, C x = true ↔ globalValid x

/--
Hybrid Obstruction Theorem (By Contradiction):
Suppose `globalValid` is invariant under `π : α → α`.
If a decider `C` breaks `π`-symmetry on some `x` (`C (π x) ≠ C x`),
then `C` cannot decide `globalValid`.
-/
theorem hybrid_symmetry_contradiction {α : Type}
    (C : α → Bool) (globalValid : α → Prop) (π : α → α)
    (h_inv : ∀ x : α, globalValid (π x) ↔ globalValid x)
    (x : α) (h_break : C (π x) ≠ C x) :
    ¬ decides C globalValid := by
  intro hdec
  have h1 : C (π x) = true ↔ C x = true := by
    rw [hdec (π x), hdec x]
    exact h_inv x
  cases hpx : C (π x) <;> cases hx : C x <;> simp_all

/--
Hybrid Sheaf-Orbit Obstruction:
If `S` has a global sheaf obstruction (`∀ x, ¬ globalValid x`),
and `C` outputs `true` on some local witness `x` (e.g. due to local consistency),
then `C` cannot decide `globalValid`.
-/
theorem hybrid_sheaf_contradiction {α : Type}
    (C : α → Bool) (globalValid : α → Prop)
    (h_obs : ∀ x : α, ¬ globalValid x)
    (x : α) (h_local_true : C x = true) :
    ¬ decides C globalValid := by
  intro hdec
  have hg := (hdec x).mp h_local_true
  exact h_obs x hg

end HybridSheafOrbit
