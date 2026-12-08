# Formal Math

A collection of machine-checked mathematical and physical formalizations in **Lean 4** by **Владимир Куланов**.

Each project lives in its own dedicated repository with a pinned `lean-toolchain`, a `Challenge.lean` statement, a complete proof verified without `sorry`, and an individual **DOI** via Zenodo.

## Published Projects

| Project | Domain | Repository | Verification | DOI |
| :--- | :--- | :--- | :--- | :--- |
| **Kerr Ergosphere Penrose Energy Extraction Limit** | Astrophysics / General Relativity | [flakeman/kerr-penrose-limit](https://github.com/flakeman/kerr-penrose-limit) | `lake build` (0 `sorry`) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24954354.svg)](https://doi.org/10.5281/zenodo.24954354) |
| **Bekenstein–Hawking Holographic Entropy Bound** | Astrophysics / Holography | [flakeman/bekenstein-hawking-bound](https://github.com/flakeman/bekenstein-hawking-bound) | `lake build` (0 `sorry`, 0 axioms) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24956335.svg)](https://doi.org/10.5281/zenodo.24956335) |
| **Algebraic Quantization on Null-Cone Causal Diamonds** | Quantum Gravity (`arXiv:2611.34924`) | [flakeman/causal-diamond-quantization](https://github.com/flakeman/causal-diamond-quantization) | `lake build` (0 `sorry`) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24957502.svg)](https://doi.org/10.5281/zenodo.24957502) |
| **Wealth Condensation Phase Transition** | Econophysics / Cross-Domain | [flakeman/wealth-condensation-transition](https://github.com/flakeman/wealth-condensation-transition) | `lake build` (0 `sorry`) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24957506.svg)](https://doi.org/10.5281/zenodo.24957506) |
| **Sheaf–CALM Obstruction Bound** | Distributed Consensus / Sheaf Theory | [flakeman/sheaf-calm-consensus](https://github.com/flakeman/sheaf-calm-consensus) | `lake build` (0 `sorry`) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24982288.svg)](https://doi.org/10.5281/zenodo.24982288) |

## Verification Standard
Every project in this collection satisfies:
1. Clean build via `lake build` on its pinned `lean-toolchain`.
2. **Zero `sorry` policy** — no unproven steps.
3. Minimal axiom footprint — depends only on standard Lean 4 core axioms (`propext`, `Classical.choice`, `Quot.sound`).
