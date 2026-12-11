# Contributing to Formal Math

Contributions, proof simplifications, and new cross-domain formalizations are welcome.

## Standards for Every Submission

1. **Zero `sorry` policy:** Every theorem must compile cleanly via `lake build` on its pinned `lean-toolchain`.
2. **Minimal axiom footprint:** Only standard Lean 4 core axioms (`propext`, `Classical.choice`, `Quot.sound`) are permitted.
3. **Executable examples:** Include `Examples.lean` with concrete numerical instantiations (`example` / `#eval`).
4. **Scientific documentation:** Provide `README.md` (with motivation, statement, verification instructions, and **Limitations**) and `paper.tex` / `paper.pdf`.

## How to Contribute

1. Open an issue or pull request describing the theorem or proof improvement.
2. Ensure `lake build` passes locally with zero warnings or `sorry`.
3. Reference the target repository or propose a new entry for the hub index.
