# Formal Math

A collection of machine-checked mathematical and physical formalizations in **Lean 4** by **Владимир Куланов**.

Each project lives in its own dedicated repository with a pinned `lean-toolchain`, a `Challenge.lean` statement, a complete proof verified without `sorry`, and an individual **DOI** via Zenodo.

## Verification Pipeline

```mermaid
flowchart LR
    A["Cross-Domain Idea"] --> B["Lean 4 Formalization (lake build, 0 sorry)"]
    B --> C["UARQP Quality Gate (Proof & Docs Audit)"]
    C --> D["GitHub Release + Paper PDF"]
    D --> E["Zenodo Archival (DOI)"]
```

## Published Projects

> **Note:** Only projects that have passed strict machine verification in **Lean 4** (`lake build`, zero `sorry`) are published here.


| # | Project | Domain | Repository | DOI |
| :---: | :--- | :--- | :--- | :--- |
| 1 | **Kerr Ergosphere Penrose Energy Extraction Limit** | Astrophysics / General Relativity | [flakeman/kerr-penrose-limit](https://github.com/flakeman/kerr-penrose-limit) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24954354.svg)](https://doi.org/10.5281/zenodo.24954354) |
| 2 | **Bekenstein–Hawking Holographic Entropy Bound** | Astrophysics / Holography | [flakeman/bekenstein-hawking-bound](https://github.com/flakeman/bekenstein-hawking-bound) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24956335.svg)](https://doi.org/10.5281/zenodo.24956335) |
| 3 | **Algebraic Quantization on Null-Cone Causal Diamonds** | Quantum Gravity (`arXiv:2611.34924`) | [flakeman/causal-diamond-quantization](https://github.com/flakeman/causal-diamond-quantization) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24957502.svg)](https://doi.org/10.5281/zenodo.24957502) |
| 4 | **Wealth Condensation Phase Transition** | Econophysics / Cross-Domain | [flakeman/wealth-condensation-transition](https://github.com/flakeman/wealth-condensation-transition) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24957506.svg)](https://doi.org/10.5281/zenodo.24957506) |
| 5 | **Sheaf–CALM Obstruction Bound** | Distributed Consensus / Sheaf Theory | [flakeman/sheaf-calm-consensus](https://github.com/flakeman/sheaf-calm-consensus) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24982288.svg)](https://doi.org/10.5281/zenodo.24982288) |
| 6 | **Bose Einstein Geothermal Bound** | Ultracold Matter & Quantum Phases × Geophysics & Climate Dynamics | [flakeman/bose-einstein-geothermal-bound](https://github.com/flakeman/bose-einstein-geothermal-bound) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25046079.svg)](https://doi.org/10.5281/zenodo.25046079) |
| 7 | **Cooldown Barrier Reserve And Availability Premium** | Robotics & Control Barrier Functions × Information Theory & Entropy | [flakeman/cooldown-barrier-reserve-and-availability-premium](https://github.com/flakeman/cooldown-barrier-reserve-and-availability-premium) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25046083.svg)](https://doi.org/10.5281/zenodo.25046083) |
| 8 | **Parity Sharp Two Robot Barrier** | Robotics & Control Barrier Functions | [flakeman/parity-sharp-two-robot-barrier](https://github.com/flakeman/parity-sharp-two-robot-barrier) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25046089.svg)](https://doi.org/10.5281/zenodo.25046089) |
| 9 | **Sheaf Control Barrier Entropy Inequality** | Sheaf Theory & Cohomology × Robotics & Control Barrier Functions | [flakeman/sheaf-control-barrier-entropy-inequality](https://github.com/flakeman/sheaf-control-barrier-entropy-inequality) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25046103.svg)](https://doi.org/10.5281/zenodo.25046103) |
| 10 | **Sheaf Entropy Graph Bound** | Sheaf Theory & Cohomology × Spectral Graph Theory | [flakeman/sheaf-entropy-graph-bound](https://github.com/flakeman/sheaf-entropy-graph-bound) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25047294.svg)](https://doi.org/10.5281/zenodo.25047294) |
| 11 | **Sheaf Robotics Entropy Theorem** | Sheaf Theory & Cohomology × Robotics & Control Barrier Functions | [flakeman/sheaf-robotics-entropy-theorem](https://github.com/flakeman/sheaf-robotics-entropy-theorem) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25047319.svg)](https://doi.org/10.5281/zenodo.25047319) |
| 12 | **Entropic Game Mhd Equilibrium Bound** | Functional Analysis × Game Theory & Equilibria × Non-Equilibrium Thermodynamics × Plasma Fusion & Magnetohydrodynamics | [flakeman/entropic-game-mhd-equilibrium-bound](https://github.com/flakeman/entropic-game-mhd-equilibrium-bound) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25090590.svg)](https://doi.org/10.5281/zenodo.25090590) |
| 13 | **Proof Carrying Redshift Equilibrium Mpc Bound** | Game Theory & Equilibria × Robust Control (MPC / H-infinity) × Astrophysics & General Relativity × Mathematical Logic & Type Theory | [flakeman/proof-carrying-redshift-equilibrium-mpc-bound](https://github.com/flakeman/proof-carrying-redshift-equilibrium-mpc-bound) | *Pending release* |
| 14 | **Quantum Neural Capacity Bound For Compositional Nash Equilibria** | Quantum Computing & Quantum Info × Formal Semantics & Linguistics × Game Theory & Equilibria × Cognitive Neuroscience | [flakeman/quantum-neural-capacity-bound-for-compositional-nash-equilibria](https://github.com/flakeman/quantum-neural-capacity-bound-for-compositional-nash-equilibria) | *Pending release* |
| 15 | **Semantic Mhd Completeness Bound** | Formal Semantics & Linguistics × Plasma Fusion & Magnetohydrodynamics | [flakeman/semantic-mhd-completeness-bound](https://github.com/flakeman/semantic-mhd-completeness-bound) | *Pending release* |
| 16 | **Symplectic Holonomic Continuity Bound** | Symplectic & Stiff ODE Solvers × Zero-Knowledge ML (zkML) × Soft Robotics & Continuum Mechanics × Formal Verification & Hoare Logic × Astrophysics & General Relativity | [flakeman/symplectic-holonomic-continuity-bound](https://github.com/flakeman/symplectic-holonomic-continuity-bound) | *Pending release* |

## Verification Standard
Every project in this collection satisfies:
1. Clean build via `lake build` on its pinned `lean-toolchain`.
2. **Zero `sorry` policy** — no unproven steps.
3. Minimal axiom footprint — depends only on standard Lean 4 core axioms (`propext`, `Classical.choice`, `Quot.sound`).
