# Algebraic Quantization on Null-Cone Causal Diamonds

A machine-checked formalization in **Lean 4** (`v4.36.0`) of the finite-dimensional Hilbert space bound for null-cone causal diamonds in algebraic quantum gravity (motivated by Chandrasekaran, *arXiv:2611.34924*).

## Verification Standard
- **Zero `sorry` policy:** Complete machine-checked proof without unproven steps.
- **Minimal axiom footprint:** Depends on zero external axioms, verified via `#print axioms` in `Challenge.lean`.

## Mathematical Statement
For a causal diamond $D$ bounded by intersecting null cones of horizon area $A$, the Hilbert space dimension $\dim \mathcal{H}(D)$ is bounded by $\dim \mathcal{H}(D) \le 2^B$ with bit-capacity $4 \ell_P^2 B \le k_B A$.

In `CausalDiamond/Proof.lean`, we prove `CausalDiamond.causal_diamond_tensor_bound`: under tensor-product composition $\mathcal{H}_1 \otimes \mathcal{H}_2$ embedded in a causal diamond of area $A \ge A_1 + A_2$, both finite-dimensionality ($\dim \mathcal{H}_1 \cdot \dim \mathcal{H}_2 \le 2^{B_1 + B_2}$) and the area-capacity bound are preserved.

## How to Verify
```bash
lake build
```
