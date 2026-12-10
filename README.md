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
| **Bose Einstein Geothermal Bound** | Ultracold Matter & Quantum Phases × Geophysics & Climate Dynamics | [flakeman/bose-einstein-geothermal-bound](https://github.com/flakeman/bose-einstein-geothermal-bound) | `lake build` (0 `sorry`) | *Pending release* |
| **Cooldown Barrier Reserve And Availability Premium** | Robotics & Control Barrier Functions × Information Theory & Entropy | [flakeman/cooldown-barrier-reserve-and-availability-premium](https://github.com/flakeman/cooldown-barrier-reserve-and-availability-premium) | `lake build` (0 `sorry`) | *Pending release* |
| **Curvature Entropy Phonon Transfer Bound** | Astrophysics & General Relativity × Non-Equilibrium Thermodynamics × Phononics & Metamaterials × Geometric Machine Learning | [flakeman/curvature-entropy-phonon-transfer-bound](https://github.com/flakeman/curvature-entropy-phonon-transfer-bound) | `lake build` (0 `sorry`) | *Pending release* |
| **Five Domain Discrete Robustness Certificate** | Formal Math | [flakeman/five-domain-discrete-robustness-certificate](https://github.com/flakeman/five-domain-discrete-robustness-certificate) | `lake build` (0 `sorry`) | *Pending release* |
| **Parity Sharp Two Robot Barrier** | Robotics & Control Barrier Functions | [flakeman/parity-sharp-two-robot-barrier](https://github.com/flakeman/parity-sharp-two-robot-barrier) | `lake build` (0 `sorry`) | *Pending release* |
| **Persistent Wake Burn Budget** | Formal Math | [flakeman/persistent-wake-burn-budget](https://github.com/flakeman/persistent-wake-burn-budget) | `lake build` (0 `sorry`) | *Pending release* |
| **Rectangular Lattice Objective Bound** | Lattice & Number Theory × Combinatorial Optimization | [flakeman/rectangular-lattice-objective-bound](https://github.com/flakeman/rectangular-lattice-objective-bound) | `lake build` (0 `sorry`) | *Pending release* |
| **Repair Bounded Quantum Morphogenesis Error** | Aging Biology & Cellular Repair × Quantum Computing & Quantum Info × Bioelectricity & Morphogenesis | [flakeman/repair-bounded-quantum-morphogenesis-error](https://github.com/flakeman/repair-bounded-quantum-morphogenesis-error) | `lake build` (0 `sorry`) | *Pending release* |
| **Ricci Flow Percolation Threshold** | Differential Geometry & Manifolds × Percolation & Network Resilience | [flakeman/ricci-flow-percolation-threshold](https://github.com/flakeman/ricci-flow-percolation-threshold) | `lake build` (0 `sorry`) | *Pending release* |
| **Sheaf Barrier Information Bound** | Sheaf Theory & Cohomology × Robotics & Control Barrier Functions | [flakeman/sheaf-barrier-information-bound](https://github.com/flakeman/sheaf-barrier-information-bound) | `lake build` (0 `sorry`) | *Pending release* |
| **Sheaf Control Barrier Entropy Inequality** | Sheaf Theory & Cohomology × Robotics & Control Barrier Functions | [flakeman/sheaf-control-barrier-entropy-inequality](https://github.com/flakeman/sheaf-control-barrier-entropy-inequality) | `lake build` (0 `sorry`) | *Pending release* |
| **Sheaf Entropy Graph Bound** | Sheaf Theory & Cohomology × Spectral Graph Theory | [flakeman/sheaf-entropy-graph-bound](https://github.com/flakeman/sheaf-entropy-graph-bound) | `lake build` (0 `sorry`) | *Pending release* |
| **Sheaf Gluing Flight Budget Bound** | Aerodynamics & Astrodynamics × Category Theory & Topos Theory | [flakeman/sheaf-gluing-flight-budget-bound](https://github.com/flakeman/sheaf-gluing-flight-budget-bound) | `lake build` (0 `sorry`) | *Pending release* |
| **Sheaf Robotics Bound** | Sheaf Theory & Cohomology × Robotics & Control Barrier Functions | [flakeman/sheaf-robotics-bound](https://github.com/flakeman/sheaf-robotics-bound) | `lake build` (0 `sorry`) | *Pending release* |
| **Sheaf Robotics Entropy Bound** | Sheaf Theory & Cohomology × Robotics & Control Barrier Functions | [flakeman/sheaf-robotics-entropy-bound](https://github.com/flakeman/sheaf-robotics-entropy-bound) | `lake build` (0 `sorry`) | *Pending release* |
| **Sheaf Robotics Entropy Theorem** | Sheaf Theory & Cohomology × Robotics & Control Barrier Functions | [flakeman/sheaf-robotics-entropy-theorem](https://github.com/flakeman/sheaf-robotics-entropy-theorem) | `lake build` (0 `sorry`) | *Pending release* |
| **Sheaf Theory Robotics Boundary Consistency** | Sheaf Theory & Cohomology × Robotics & Control Barrier Functions | [flakeman/sheaf-theory-robotics-boundary-consistency](https://github.com/flakeman/sheaf-theory-robotics-boundary-consistency) | `lake build` (0 `sorry`) | *Pending release* |
| **Sheaf Theory Robotics Invariance** | Sheaf Theory & Cohomology × Robotics & Control Barrier Functions | [flakeman/sheaf-theory-robotics-invariance](https://github.com/flakeman/sheaf-theory-robotics-invariance) | `lake build` (0 `sorry`) | *Pending release* |
| **Twisted Cycle Barrier Budget** | Robotics & Control Barrier Functions | [flakeman/twisted-cycle-barrier-budget](https://github.com/flakeman/twisted-cycle-barrier-budget) | `lake build` (0 `sorry`) | *Pending release* |
