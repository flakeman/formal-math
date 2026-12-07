# Kerr Ergosphere Penrose Energy Extraction Limit

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24954354.svg)](https://doi.org/10.5281/zenodo.24954354)

A machine-checked formalization in **Lean 4** (`v4.36.0`) of the Penrose energy extraction efficiency bound for rotating Kerr black holes.

## Verification Standard
- **Zero `sorry` policy:** Complete machine-checked proof without unproven steps.
- **Minimal axiom footprint:** Depends only on the standard Lean 4 core axioms (`propext`, `Classical.choice`, `Quot.sound`), verified via `#print axioms` in `Challenge.lean`.

## Mathematical Statement
By the Christodoulou–Ruffini mass formula for a Kerr black hole with initial mass $M > 0$ and irreducible mass $M_{\text{irr}}$, the irreducible mass satisfies the lower bound:
$$2 M_{\text{irr}}^2 \ge M^2$$

Consequently, the maximum extractable rotational energy fraction
$$\eta = \frac{M - M_{\text{irr}}}{M} = 1 - \frac{M_{\text{irr}}}{M}$$
is strictly bounded by:
$$\eta < 1 - 0.707 = 29.3\%$$

In `KerrPenrose/Proof.lean`, this is formalized as `KerrPenrose.penrose_efficiency_bound_293`:
```lean
theorem penrose_efficiency_bound_293
    (M M_irr : Nat)
    (hM : M > 0)
    (h_bound : 2 * M_irr * M_irr ≥ M * M) :
    1000 * M_irr > 707 * M
```

## Project Structure
- `lean-toolchain` — pinned Lean 4 version (`leanprover/lean4:v4.36.0`)
- `lakefile.toml` — Lake build configuration
- `Challenge.lean` — theorem statement and axiom footprint check
- `KerrPenrose/Proof.lean` — complete formal proof

## How to Verify
```bash
lake build
```
