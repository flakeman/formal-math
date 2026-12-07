# Formal Math

A collection of machine-checked mathematical and physical formalizations in **Lean 4** by **Владимир Куланов**.

Each subdirectory is a self-contained Lake project with its own pinned `lean-toolchain`, `Challenge.lean` statement, and complete proof verified without `sorry`.

## Projects

| Project | Domain | Status |
| :--- | :--- | :--- |
| [`kerr-penrose-limit/`](./kerr-penrose-limit) | Astrophysics / General Relativity | Verified (`lake build`, zero `sorry`) |

## Verification Standard
Every subproject must:
1. Build cleanly with `lake build` on its pinned `lean-toolchain`.
2. Contain zero `sorry` axioms.
3. Depend only on standard Lean 4 core axioms (`propext`, `Classical.choice`, `Quot.sound`).
