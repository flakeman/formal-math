/-
  Algebraic Quantization on Null-Cone Causal Diamonds
  Formalized in Lean 4 without `sorry` and without external axioms.
-/

namespace CausalDiamond

/--
  Finite-dimensionality bound for a causal diamond Hilbert space:
  `dimH ≤ 2^B`, where `B` is the integer bit-capacity bounded by
  the null-cone horizon area `A` via `4 * lP2 * B ≤ kB * A`.
-/
def CausalDiamondBound (lP2 kB A dimH B : Nat) : Prop :=
  dimH ≤ 2 ^ B ∧ 4 * lP2 * B ≤ kB * A

/--
  Tensor-product composition of two independent causal diamonds:
  If `D₁` and `D₂` satisfy the causal diamond finite-dimensionality bound
  with bit capacities `B₁, B₂` and areas `A₁, A₂`, and they embed into a
  causal diamond of boundary area `A ≥ A₁ + A₂`, then the composite
  Hilbert space dimension `dimH₁ * dimH₂` is bounded by `2^(B₁ + B₂)`
  and preserves the area-capacity bound `4 * lP2 * (B₁ + B₂) ≤ kB * A`.
-/
theorem causal_diamond_tensor_bound
    (lP2 kB A₁ A₂ A dimH₁ dimH₂ B₁ B₂ : Nat)
    (h₁ : CausalDiamondBound lP2 kB A₁ dimH₁ B₁)
    (h₂ : CausalDiamondBound lP2 kB A₂ dimH₂ B₂)
    (h_area : A ≥ A₁ + A₂) :
    CausalDiamondBound lP2 kB A (dimH₁ * dimH₂) (B₁ + B₂) := by
  rcases h₁ with ⟨hdim₁, hcap₁⟩
  rcases h₂ with ⟨hdim₂, hcap₂⟩
  constructor
  · calc dimH₁ * dimH₂
        ≤ 2 ^ B₁ * 2 ^ B₂ := Nat.mul_le_mul hdim₁ hdim₂
      _ = 2 ^ (B₁ + B₂) := (Nat.pow_add 2 B₁ B₂).symm
  · calc 4 * lP2 * (B₁ + B₂)
        = 4 * lP2 * B₁ + 4 * lP2 * B₂ := Nat.mul_add (4 * lP2) B₁ B₂
      _ ≤ kB * A₁ + kB * A₂ := Nat.add_le_add hcap₁ hcap₂
      _ = kB * (A₁ + A₂) := (Nat.mul_add kB A₁ A₂).symm
      _ ≤ kB * A := Nat.mul_le_mul_left kB h_area

end CausalDiamond
