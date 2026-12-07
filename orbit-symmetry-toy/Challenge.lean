/-!
# Candidate 2: Orbit Symmetry Obstruction (GCT-Style Invariant)

Formalizes the minimal orbit-symmetry obstruction:
if a target function `f` is invariant under a group action / permutation `π`
(`∀ x, f (x ∘ π) = f x`), then any circuit/model `C` that separates `x` from `x ∘ π`
(`C x ≠ C (x ∘ π)`) cannot compute `f`.

Zero `sorry` policy: all theorems are machine-checked by Lean 4.
-/

namespace OrbitSymmetryToy

/-- Symmetry invariance of a boolean function under a coordinate map `π`. -/
def isInvariant {n : Nat} (f : (Fin n → Bool) → Bool) (π : Fin n → Fin n) : Prop :=
  ∀ x : Fin n → Bool, f (fun i => x (π i)) = f x

/--
Orbit Symmetry Obstruction Theorem:
If `f` is `π`-invariant, any `C` that breaks `π`-symmetry on some `x`
cannot equal `f`.
-/
theorem orbit_symmetry_obstruction {n : Nat}
    (f C : (Fin n → Bool) → Bool) (π : Fin n → Fin n)
    (h_inv : isInvariant f π)
    (x : Fin n → Bool)
    (h_break : C (fun i => x (π i)) ≠ C x) :
    C ≠ f := by
  intro heq
  subst heq
  exact h_break (h_inv x)

end OrbitSymmetryToy
