/-
  Kerr Ergosphere Penrose Energy Extraction Limit
  Formalized in Lean 4 without `sorry` and without external axioms.
-/

namespace KerrPenrose

private theorem mul_sq_scale (k a : Nat) :
    (k * a) * (k * a) = (k * k) * (a * a) := by
  simp only [Nat.mul_left_comm, Nat.mul_comm]

/--
  Exact integer-scaled bound for the Christodoulou–Ruffini irreducible mass:
  If `M > 0` and `2 * M_irr^2 ≥ M^2`, then `1000 * M_irr > 707 * M`,
  which proves `η = (M - M_irr) / M < 0.293` (strictly `< 29.3%`).
-/
theorem penrose_efficiency_bound_293
    (M M_irr : Nat)
    (hM : M > 0)
    (h_bound : 2 * M_irr * M_irr ≥ M * M) :
    1000 * M_irr > 707 * M := by
  have h1 : (1000 * M_irr) * (1000 * M_irr) ≥ 500000 * (M * M) := by
    have h_eq : (1000 * M_irr) * (1000 * M_irr) = 500000 * (2 * M_irr * M_irr) := by
      rw [mul_sq_scale]
      rw [Nat.mul_assoc 500000 2, ← Nat.mul_assoc 500000 2]
      simp only [Nat.mul_assoc]
    rw [h_eq]
    exact Nat.mul_le_mul_left 500000 h_bound
  have h2 : (707 * M) * (707 * M) = 499849 * (M * M) := by
    rw [mul_sq_scale]
  have hMM : M * M > 0 := Nat.mul_pos hM hM
  have h_gt : (1000 * M_irr) * (1000 * M_irr) > (707 * M) * (707 * M) := by
    omega
  exact Classical.byContradiction fun h_neg => by
    have h_le : 1000 * M_irr ≤ 707 * M := Nat.le_of_not_lt h_neg
    have h_sq_le : (1000 * M_irr) * (1000 * M_irr) ≤ (707 * M) * (707 * M) :=
      Nat.mul_le_mul h_le h_le
    omega

end KerrPenrose
